import { getApps, initializeApp } from 'firebase-admin/app';
import { getDataConnect } from 'firebase-admin/data-connect';
import { getMessaging } from 'firebase-admin/messaging';
import { logger } from 'firebase-functions';
import { onMutationExecuted } from 'firebase-functions/dataconnect';
import {
  connectorConfig,
  deleteExpiredChatMessages,
  removeInvalidFcmToken,
  taskNotificationDetails,
} from '@dataconnect/admin-generated';
import { onSchedule } from 'firebase-functions/v2/scheduler';

if (getApps().length === 0) initializeApp();

const dataConnect = getDataConnect(connectorConfig);
const connector = 'sahakara';
const service = 'sahakara-f78dd-service';

export const cleanupExpiredChatMessages = onSchedule(
  {
    schedule: 'every day 03:00',
    timeZone: 'UTC',
    region: 'asia-southeast1',
  },
  async () => {
    const expiredBefore = new Date(
      Date.now() - 7 * 24 * 60 * 60 * 1000,
    ).toISOString();
    try {
      const result = await deleteExpiredChatMessages(dataConnect, {
        expiredBefore,
      });
      logger.info('Deleted expired chat messages', {
        deletedCount: result.data.chatMessage_deleteMany,
        expiredBefore,
      });
    } catch (error) {
      logger.error('Could not delete expired chat messages', {
        expiredBefore,
        errorCode: error?.code,
        errorMessage: error?.message ?? String(error),
      });
      throw error;
    }
  },
);

export const notifyAssignedMaid = onMutationExecuted(
  {
    region: 'asia-southeast1',
    service,
    connector,
    operation: 'AssignDailyTask',
  },
  async (event) => {
    const payload = event.data?.payload;
    const errors = payload?.errors ?? [];
    if (event.authType !== 'app_user' || errors.length > 0) {
      logger.warn('Skipping task assignment notification', {
        eventId: event.id,
        authType: event.authType,
        errors: errors.map(({ message }) => message),
      });
      return;
    }

    const { id, assignedToId } = payload?.variables ?? {};
    if (!id || !assignedToId) {
      logger.error('AssignDailyTask event is missing task or assignee IDs', {
        eventId: event.id,
      });
      return;
    }
    logger.info('Processing task reassignment notification', {
      eventId: event.id,
      taskId: id,
      memberId: assignedToId,
    });
    await notifyTaskAssignee(id, assignedToId);
  },
);

export const notifyNewAssignedTask = onMutationExecuted(
  {
    region: 'asia-southeast1',
    service,
    connector,
    operation: 'AddDailyTask',
  },
  async (event) => {
    const payload = event.data?.payload;
    const errors = payload?.errors ?? [];
    const { assignedToId } = payload?.variables ?? {};
    if (event.authType !== 'app_user' || errors.length > 0) {
      logger.warn('Skipping new-task notification', {
        eventId: event.id,
        authType: event.authType,
        errors: errors.map(({ message }) => message),
      });
      return;
    }
    if (!assignedToId) {
      logger.info('New task was created without an assignee', {
        eventId: event.id,
      });
      return;
    }

    const taskId = payload.data?.task_insert?.id;
    if (!taskId) {
      logger.error('AddDailyTask event did not include its task ID', {
        eventId: event.id,
      });
      return;
    }
    logger.info('Processing new assigned task notification', {
      eventId: event.id,
      taskId,
      memberId: assignedToId,
    });
    await notifyTaskAssignee(taskId, assignedToId);
  },
);

async function notifyTaskAssignee(taskId, expectedMemberId) {
  let result;
  try {
    result = await taskNotificationDetails(dataConnect, { taskId });
  } catch (error) {
    logger.error('Could not load task-assignment notification details', {
      taskId,
      expectedMemberId,
      errorCode: error?.code,
      errorMessage: error?.message ?? String(error),
    });
    throw error;
  }

  const task = result.data.tasks[0];
  if (!task) {
    logger.warn('Task-assignment notification task was not found', {
      taskId,
      expectedMemberId,
    });
    return;
  }
  if (!task.assignedTo) {
    logger.warn('Task-assignment notification task has no assignee', {
      taskId,
    });
    return;
  }
  if (expectedMemberId && task.assignedTo.id !== expectedMemberId) {
    logger.warn('Task assignment changed before notification lookup', {
      taskId,
      expectedMemberId,
      currentMemberId: task.assignedTo.id,
    });
    return;
  }

  const user = task.assignedTo.user;
  const deviceTokens = user.userDeviceTokens_on_user.map(({ token }) => token);
  if (deviceTokens.length === 0) {
    logger.warn('Assigned maid has no registered FCM device tokens', {
      taskId,
      memberId: task.assignedTo.id,
    });
    return;
  }

  const taskTitle = (
    user.language === 'si'
      ? task.template.library?.nameSi ?? task.template.customTitleSi
      : user.language === 'ta'
        ? task.template.library?.nameTa ?? task.template.customTitleTa
        : task.template.library?.nameEn ?? task.template.customTitle
  ) ?? task.template.customTitle ?? task.template.library?.nameEn ?? 'A new task';
  const title =
    user.language === 'si'
      ? 'නව කාර්යයක් පවරා ඇත'
      : user.language === 'ta'
        ? 'புதிய பணி ஒதுக்கப்பட்டுள்ளது'
        : 'New Task Assigned';
  const details = [
    `Task: ${taskTitle}`,
    `Household: ${task.template.household.name}`,
    `Due: ${task.dueDate}`,
    `Priority: ${task.template.priority}`,
    task.template.estMinutes == null
      ? null
      : `Estimated time: ${task.template.estMinutes} minutes`,
  ].filter(Boolean);
  const invalidTokenCodes = new Set([
    'messaging/registration-token-not-registered',
    'messaging/invalid-registration-token',
  ]);

  for (const token of deviceTokens) {
    try {
      const messageId = await getMessaging().send({
        token,
        notification: { title, body: details.join(' • ') },
        data: { type: 'task_assigned', taskId },
        android: { priority: 'high' },
      });
      logger.info('Sent task-assignment notification', {
        taskId,
        memberId: task.assignedTo.id,
        messageId,
      });
    } catch (error) {
      if (invalidTokenCodes.has(error.code)) {
        logger.warn('Removing invalid FCM token for assigned maid', {
          taskId,
          memberId: task.assignedTo.id,
          errorCode: error.code,
        });
        try {
          await removeInvalidFcmToken(dataConnect, { token });
          logger.info('Removed invalid FCM token', {
            taskId,
            memberId: task.assignedTo.id,
          });
        } catch (cleanupError) {
          logger.error('Could not remove invalid FCM token', {
            taskId,
            memberId: task.assignedTo.id,
            errorCode: cleanupError?.code,
            errorMessage: cleanupError?.message ?? String(cleanupError),
          });
          throw cleanupError;
        }
        continue;
      }
      logger.error('Failed to send task-assignment notification', {
        taskId,
        memberId: task.assignedTo.id,
        errorCode: error?.code,
        errorMessage: error?.message ?? String(error),
      });
    }
  }
}
