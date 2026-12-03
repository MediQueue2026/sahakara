import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_data.dart';

class ChatReadState {
  static final unreadThreadIds = ValueNotifier<Set<String>>(<String>{});
  static String? _profileId;
  static int _revision = 0;

  static Future<void> refresh({
    required String profileId,
    required List<ChatThreadRow> threads,
  }) async {
    _activateProfile(profileId);
    final revision = ++_revision;
    final preferences = await SharedPreferences.getInstance();
    final cutoff = DateTime.now().toUtc().subtract(const Duration(days: 7));
    final unread = <String>{};

    for (final thread in threads) {
      final latest = thread.chatMessages_on_thread.firstOrNull;
      if (latest == null || latest.sender.id == profileId) continue;

      final sentAt = latest.createdAt.toDateTime();
      if (!sentAt.isAfter(cutoff)) continue;

      final lastReadMillis =
          preferences.getInt(_readKey(profileId, thread.id)) ?? 0;
      final lastRead = DateTime.fromMillisecondsSinceEpoch(
        lastReadMillis,
        isUtc: true,
      );
      if (sentAt.isAfter(lastRead)) unread.add(thread.id);
    }

    if (_revision == revision && _profileId == profileId) {
      unreadThreadIds.value = unread;
    }
  }

  static Future<void> markThreadRead({
    required String profileId,
    required String threadId,
    DateTime? through,
  }) async {
    _activateProfile(profileId);
    ++_revision;
    unreadThreadIds.value = {...unreadThreadIds.value}..remove(threadId);

    final preferences = await SharedPreferences.getInstance();
    final key = _readKey(profileId, threadId);
    final current = preferences.getInt(key) ?? 0;
    final readThrough =
        (through ?? DateTime.now()).toUtc().millisecondsSinceEpoch;
    if (readThrough > current) {
      await preferences.setInt(key, readThrough);
    }
  }

  static void _activateProfile(String profileId) {
    if (_profileId == profileId) return;
    _profileId = profileId;
    ++_revision;
    unreadThreadIds.value = <String>{};
  }

  static String _readKey(String profileId, String threadId) =>
      'chat.lastRead.$profileId.$threadId';
}
