import 'dart:async';
import 'dart:math';
import 'dart:typed_data';

import 'package:firebase_data_connect/firebase_data_connect.dart'
    show DataSource, QueryFetchPolicy, Timestamp;
import 'package:firebase_storage/firebase_storage.dart';
import 'package:translator/translator.dart';

import '../dataconnect_generated/sahakara.dart';
import 'firebase_client.dart';

// Shorter names for the generated Data Connect result types the screens use.
typedef Profile = MyProfileUsers;
typedef MaidProfile = MaidProfileByEmailUsers;
typedef AvailableMaid = AvailableMaidsUsers;
typedef Household = MyMembershipHouseholdMembersHousehold;
typedef Member = HouseholdMembersHouseholdMembers;
typedef CurrentContract = CurrentContractContracts;
typedef HouseholdInvite = MyHouseholdInvitesHouseholdMembers;
typedef LibraryTask = LibraryTasksLibraryTasks;
typedef HouseholdTask = HouseholdTasksForDayTasks;
typedef MyTask = MyTasksForDayTasks;
typedef AttendanceRecord = MyAttendanceAttendances;
typedef LeaveRequest = MyLeaveRequestsLeaveRequests;
typedef HouseholdAttendance = HouseholdAttendanceAttendances;
typedef HouseholdLeaveRequest = HouseholdLeaveRequestsLeaveRequests;
typedef MySalaryPayment = MySalaryPaymentsSalaryPayments;
typedef HouseholdSalaryPayment = HouseholdSalaryPaymentsSalaryPayments;
typedef MyAdvanceRequest = MyAdvanceRequestsAdvanceRequests;
typedef HouseholdAdvanceRequest = HouseholdAdvanceRequestsAdvanceRequests;
typedef ChatThreadRow = MyChatThreadsChatThreads;
typedef ChatContact = MyChatContactsUsers;
typedef ChatMessageRow = ChatMessagesChatMessages;

class Membership {
  final String id;
  final EnumValue<MemberRole> role;
  final bool active;
  final EnumValue<MembershipStatus> status;
  final MyMembershipHouseholdMembersHousehold household;

  const Membership({
    required this.id,
    required this.role,
    required this.active,
    required this.status,
    required this.household,
  });

  /// The placeholder from [AppData.previewMaidMembership]: a maid account
  /// that hasn't joined a household yet.
  bool get isUnassigned => id == AppData.previewMembershipId;
}

/// The account type and (on sign-up) name picked on the login screen,
/// handed to [AppData.ensureUserProfile] once Firebase Auth has signed in.
class AuthIntent {
  final AccountType accountType;
  final String? name;

  const AuthIntent({required this.accountType, this.name});
}

/// Signed in through the owner option with a maid account, or vice versa.
class WrongAccountTypeException implements Exception {
  /// The type the account is actually registered as: 'owner' or 'maid'.
  final String accountType;

  const WrongAccountTypeException(this.accountType);
}

/// Small data-access helpers shared across the mobile screens. Each one
/// calls an operation from dataconnect/connector/ — that's where the schema
/// and the access rules live; this just wraps them thinly.
class AppData {
  static Stream<List<ChatThreadRow>> watchMyChatThreads() async* {
    final query = db.myChatThreads();
    final initial = await query
        .ref()
        .execute(fetchPolicy: QueryFetchPolicy.serverOnly)
        .timeout(
          const Duration(seconds: 20),
          onTimeout: () => throw TimeoutException(
            'Loading conversations timed out. Check your connection and deployment.',
          ),
        );
    yield initial.data.chatThreads;
    yield* _withRefresh(
      query
          .ref()
          .subscribe()
          .where((result) => result.source == DataSource.server)
          .map((result) => result.data.chatThreads),
      () async => (await query.ref().execute(
                fetchPolicy: QueryFetchPolicy.serverOnly,
              ))
          .data
          .chatThreads,
      const Duration(seconds: 6),
    );
  }

  static Stream<List<ChatContact>> watchMyChatContacts() async* {
    final query = db.myChatContacts();
    final initial = await query.execute().timeout(
          const Duration(seconds: 20),
          onTimeout: () => throw TimeoutException(
            'Loading chat contacts timed out. Check your connection and deployment.',
          ),
        );
    yield initial.data.users;
    yield* query.ref().subscribe().map((result) => result.data.users);
  }

  static Stream<List<ChatMessageRow>> watchChatMessages(
    String threadId,
  ) async* {
    final since = Timestamp.fromJson(
      DateTime.now()
          .toUtc()
          .subtract(const Duration(days: 7))
          .toIso8601String(),
    );
    final query = db.chatMessages(threadId: threadId, since: since);
    final initial = await query
        .ref()
        .execute(fetchPolicy: QueryFetchPolicy.serverOnly)
        .timeout(
          const Duration(seconds: 20),
          onTimeout: () => throw TimeoutException(
            'Loading messages timed out. Check your connection and deployment.',
          ),
        );
    yield initial.data.chatMessages;
    yield* _withRefresh(
          query
              .ref()
              .subscribe()
              .where((result) => result.source == DataSource.server)
              .map((result) => result.data.chatMessages),
      () async => (await query.ref().execute(
                fetchPolicy: QueryFetchPolicy.serverOnly,
              ))
          .data
          .chatMessages,
      const Duration(seconds: 3),
    );
  }

  static Future<List<ChatMessageRow>> fetchChatMessages(
    String threadId,
  ) async {
    final since = Timestamp.fromJson(
      DateTime.now()
          .toUtc()
          .subtract(const Duration(days: 7))
          .toIso8601String(),
    );
    final result = await db
        .chatMessages(threadId: threadId, since: since)
        .ref()
        .execute(fetchPolicy: QueryFetchPolicy.serverOnly)
        .timeout(
          const Duration(seconds: 20),
          onTimeout: () => throw TimeoutException(
            'Refreshing messages timed out. Check your connection and deployment.',
          ),
        );
    return result.data.chatMessages;
  }

  static Stream<T> _withRefresh<T>(
    Stream<T> updates,
    Future<T> Function() refresh,
    Duration interval,
  ) {
    late final StreamController<T> controller;
    StreamSubscription<T>? subscription;
    Timer? timer;
    var refreshing = false;

    controller = StreamController<T>(
      onListen: () {
        subscription = updates.listen(
          controller.add,
          onError: controller.addError,
        );
        timer = Timer.periodic(interval, (_) async {
          if (refreshing || controller.isClosed) return;
          refreshing = true;
          try {
            final result =
                await refresh().timeout(const Duration(seconds: 15));
            if (!controller.isClosed) controller.add(result);
          } catch (error, stackTrace) {
            if (!controller.isClosed) controller.addError(error, stackTrace);
          } finally {
            refreshing = false;
          }
        });
      },
      onCancel: () async {
        timer?.cancel();
        await subscription?.cancel();
      },
    );

    return controller.stream;
  }

  static Future<String> getOrCreateChatThread({
    required String ownerId,
    required String maidId,
  }) async {
    final existing = await _findChatThread(ownerId: ownerId, maidId: maidId);
    if (existing != null) return existing;

    try {
      final result =
          await db.createChatThread(ownerId: ownerId, maidId: maidId).execute();
      return result.data.chatThread_insert.id;
    } catch (error, stackTrace) {
      final raced = await _findChatThread(ownerId: ownerId, maidId: maidId);
      if (raced != null) return raced;
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  static Future<String?> _findChatThread({
    required String ownerId,
    required String maidId,
  }) async {
    final result =
        await db.chatThreadForPair(ownerId: ownerId, maidId: maidId).execute();
    final threads = result.data.chatThreads;
    return threads.isEmpty ? null : threads.first.id;
  }

  static Future<void> sendChatMessage({
    required String threadId,
    required String body,
  }) async {
    final trimmedBody = body.trim();
    if (trimmedBody.isEmpty) return;
    await db.sendChatMessage(threadId: threadId, body: trimmedBody).execute();
  }

  /// Categories a maid can select as services offered in their profile.
  /// The original kitchen and other options remain available for existing
  /// profiles.
  static const maidWorkCategories = [
    TaskCategory.cleaning,
    TaskCategory.cooking,
    TaskCategory.childcare,
    TaskCategory.elderly_care,
    TaskCategory.newborn_care,
    TaskCategory.laundry,
    TaskCategory.pet_care,
    TaskCategory.kitchen,
    TaskCategory.other,
  ];

  /// Finds or creates the `User` row for the signed-in account.
  ///
  /// [signUp] carries what the login screen collected: it's set for the
  /// session that just signed up or signed in, and null when the app starts
  /// on a remembered session. A brand-new account is saved with its name and
  /// account type; an existing one must match the type chosen on the login
  /// screen, or this throws [WrongAccountTypeException]. Returns null when
  /// there's no row yet and no [signUp] to say which type to save — the
  /// caller then asks the user.
  ///
  /// An owner can add a maid by email before they have ever logged in
  /// (see [addMaidByEmail]), which creates a `User` row with no `authUid`
  /// yet. The first time that email address actually signs in, this claims
  /// that row instead of creating a duplicate one. The same goes for a row
  /// whose Firebase account was deleted and re-created (e.g. the Auth
  /// emulator dropping its users on restart).
  static Future<Profile?> ensureUserProfile({AuthIntent? signUp}) async {
    var profile = await _myProfile();
    if (profile == null) {
      if (signUp == null) return null;
      await db
          .createMyProfile(
            name: signUp.name ?? auth.currentUser?.email ?? '',
            accountType: signUp.accountType,
          )
          .execute();
      return (await _myProfile())!;
    }
    final storedType = profile.accountType.stringValue;
    if (signUp != null && storedType != signUp.accountType.name) {
      throw WrongAccountTypeException(storedType);
    }
    if (profile.authUid != auth.currentUser?.uid) {
      await db.claimInvitedProfile().execute();
      final name = signUp?.name;
      if (name != null) await db.setMyName(name: name).execute();
      profile = await _myProfile();
    }
    return profile!;
  }

  /// The signed-in user's profile as currently saved, e.g. to show edits
  /// made in Settings.
  static Future<Profile?> fetchMyProfile() => _myProfile();

  static Future<Profile?> _myProfile() async {
    final result = await db.myProfile().execute();
    return result.data.users.firstOrNull;
  }

  /// [language] is an app language code: 'en', 'si' or 'ta'.
  static Future<void> setLanguage(String language) async {
    await db
        .setMyLanguage(language: AppLanguage.values.byName(language))
        .execute();
  }

  /// Saves the signed-in user's own profile. [spokenLanguages] are app
  /// language codes: 'en', 'si' or 'ta'. Owners pass no [preferredAreas].
  static Future<void> saveProfile({
    required String name,
    List<String> preferredAreas = const [],
    required List<String> spokenLanguages,
    List<String> workCategories = const [],
    List<String> workArrangements = const [],
  }) async {
    await db
        .setMyProfile(
          name: name,
          preferredAreas: preferredAreas,
          spokenLanguages:
              spokenLanguages.map(AppLanguage.values.byName).toList(),
        )
        .workCategories(workCategories.map(TaskCategory.values.byName).toList())
        .workArrangements(
          workArrangements.map(MaidWorkArrangement.values.byName).toList(),
        )
        .execute();
  }

  /// Uploads the signed-in user's profile picture and saves its URL.
  static Future<String> uploadProfilePhoto({required Uint8List bytes}) async {
    final uid = auth.currentUser?.uid;
    if (uid == null) throw StateError('Not signed in');
    final ref = storage.ref('users/$uid/profile/photo.jpg');
    await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
    final url = await ref.getDownloadURL();
    await db.setMyProfilePhoto().profilePhoto(url).execute();
    return url;
  }

  /// The signed-in user's first active household membership. The schema
  /// supports several (multi-house, Phase 3) — the basics here just use
  /// the first one.
  static Future<Membership?> fetchMyMembership() async {
    // Both at once, to save a round trip when there's no active one.
    final (result, pendingResult) = await (
      db.myMembership().execute(),
      db.pendingMyMembership().execute(),
    ).wait;
    final activeMember = result.data.householdMembers.firstOrNull;
    if (activeMember != null) {
      return Membership(
        id: activeMember.id,
        role: activeMember.role,
        active: true,
        status: const Known(MembershipStatus.accepted),
        household: activeMember.household,
      );
    }
    final pendingMember = pendingResult.data.householdMembers.firstOrNull;
    if (pendingMember != null) {
      return Membership(
        id: pendingMember.id,
        role: pendingMember.role,
        active: false,
        status: const Known(MembershipStatus.pending),
        household: MyMembershipHouseholdMembersHousehold(
          id: pendingMember.household.id,
          name: pendingMember.household.name,
          address: pendingMember.household.address,
          area: pendingMember.household.area,
        ),
      );
    }
    return null;
  }

  static const previewMembershipId = '00000000-0000-0000-0000-000000000000';

  static Membership previewMaidMembership() => Membership(
        id: previewMembershipId,
        role: const Known(MemberRole.maid),
        active: false,
        status: const Known(MembershipStatus.pending),
        household: MyMembershipHouseholdMembersHousehold(
          id: '00000000-0000-0000-0000-000000000000',
          name: '',
        ),
      );

  static Future<Membership?> fetchMyMembershipById(String id) async {
    final result = await db.myMembershipById(id: id).execute();
    final member = result.data.householdMembers.firstOrNull;
    if (member == null) return null;
    return Membership(
      id: member.id,
      role: member.role,
      active: true,
      status: const Known(MembershipStatus.accepted),
      household: MyMembershipHouseholdMembersHousehold(
        id: member.household.id,
        name: member.household.name,
        address: member.household.address,
      ),
    );
  }

  /// Creates the household with the signed-in user as its owner.
  static Future<void> createHousehold({
    required String name,
    required String address,
  }) async {
    await db.createHousehold(name: name).address(address).execute();
  }

  static Future<List<Member>> fetchHouseholdMembers(String householdId) async {
    final result =
        await db.householdMembers(householdId: householdId).execute();
    return result.data.householdMembers;
  }

  /// Owner asks a maid, by email address, to join the household on the
  /// proposed contract. Links their existing `User` row, or pre-creates one
  /// (see [ensureUserProfile] for the matching claim-on-login side). They
  /// join as a pending member and become staff only once they accept
  /// (see [fetchMyHouseholdInvites]). Someone the owner removed earlier gets
  /// their old member row back as a pending request, keeping their history.
  static Future<void> addMaidByEmail({
    required String householdId,
    required String email,
    required String payType,
    required double rate,
    double? allowance,
    int? durationMonths,
    int? durationDays,
    String? offDays,
    String? workingHours,
  }) async {
    // Firebase Auth lower-cases emails, so match that when looking up and
    // pre-creating rows.
    email = email.trim().toLowerCase();
    final pay = PayType.values.byName(payType);
    final existing = await db.userIdByEmail(email: email).execute();
    final userId = existing.data.users.firstOrNull?.id;
    if (userId == null) {
      await db
          .inviteHouseholdMember(
            householdId: householdId,
            email: email,
            role: MemberRole.maid,
            payType: pay,
            rate: rate,
          )
          .allowance(allowance)
          .durationMonths(durationMonths)
          .durationDays(durationDays)
          .offDays(offDays)
          .workingHours(workingHours)
          .execute();
      return;
    }
    await addMaidByUserId(
      householdId: householdId,
      userId: userId,
      payType: payType,
      rate: rate,
      allowance: allowance,
      durationMonths: durationMonths,
      durationDays: durationDays,
      offDays: offDays,
      workingHours: workingHours,
    );
  }

  /// Owner asks a registered maid selected from the available-maid list to
  /// join. Availability is checked again by the Data Connect mutation.
  static Future<void> addMaidByUserId({
    required String householdId,
    required String userId,
    required String payType,
    required double rate,
    double? allowance,
    int? durationMonths,
    int? durationDays,
    String? offDays,
    String? workingHours,
  }) async {
    final pay = PayType.values.byName(payType);
    final wasRemoved = (await fetchHouseholdMembers(householdId)).any(
      (m) =>
          m.user.id == userId &&
          m.status.stringValue == 'accepted' &&
          !m.active,
    );
    if (wasRemoved) {
      await db
          .reinviteHouseholdMember(
            householdId: householdId,
            userId: userId,
            role: MemberRole.maid,
            payType: pay,
            rate: rate,
          )
          .allowance(allowance)
          .durationMonths(durationMonths)
          .durationDays(durationDays)
          .offDays(offDays)
          .workingHours(workingHours)
          .execute();
    } else {
      await db
          .addHouseholdMember(
            householdId: householdId,
            userId: userId,
            role: MemberRole.maid,
            payType: pay,
            rate: rate,
          )
          .allowance(allowance)
          .durationMonths(durationMonths)
          .durationDays(durationDays)
          .offDays(offDays)
          .workingHours(workingHours)
          .execute();
    }
  }

  /// Registered maid accounts with no current contract or contract offer in
  /// any household. Contact details are intentionally not part of the result.
  static Future<List<AvailableMaid>> fetchAvailableMaids() async {
    final result = await db.availableMaids().execute();
    return result.data.users;
  }

  /// The maid profile for [email], for an owner to look at before asking
  /// them to join. Null when that address has no maid account yet.
  static Future<MaidProfile?> fetchMaidProfileByEmail(String email) async {
    final result = await db
        .maidProfileByEmail(email: email.trim().toLowerCase())
        .execute();
    return result.data.users.firstOrNull;
  }

  /// Owner sets the town or neighbourhood the house is in. An empty
  /// [area] clears it.
  static Future<void> setHouseholdArea({
    required String householdId,
    required String area,
  }) async {
    await db
        .setHouseholdArea(householdId: householdId)
        .area(area.trim().isEmpty ? null : area.trim())
        .execute();
  }

  /// Owner withdraws a request that hasn't been accepted, or removes one
  /// that was declined.
  static Future<void> cancelHouseholdInvite(String memberId) async {
    await db.cancelHouseholdInvite(id: memberId).execute();
  }

  /// Owner removes a staff member who had joined: they become inactive (their
  /// history is kept), their contract ends today and their upcoming tasks
  /// are unassigned.
  static Future<void> removeHouseholdMember(String memberId) async {
    await db.removeHouseholdMember(id: memberId).execute();
  }

  /// Requests for the signed-in user to join a household that are waiting
  /// for an answer, each with its proposed contract.
  static Future<List<HouseholdInvite>> fetchMyHouseholdInvites() async {
    final result = await db.myHouseholdInvites().execute();
    return result.data.householdMembers;
  }

  /// Accepting makes the signed-in user an active member of that household
  /// and starts the proposed contract today.
  static Future<void> respondToHouseholdInvite({
    required String memberId,
    required bool accept,
  }) async {
    if (accept) {
      await db.acceptHouseholdInvite(id: memberId).execute();
    } else {
      await db.declineHouseholdInvite(id: memberId).execute();
    }
  }

  static Future<CurrentContract?> fetchCurrentContract(String memberId) async {
    final result = await db.currentContract(memberId: memberId).execute();
    return result.data.contracts.firstOrNull;
  }

  /// Closes any open contract for [memberId] and inserts a new one — a raise
  /// or a changed schedule is a new contract row, not an edit, so past
  /// months still calculate at the old rate. Both happen in one transaction
  /// (see SaveContract in dataconnect/connector/mutations.gql).
  static Future<void> saveContract({
    required String memberId,
    required String payType,
    required double rate,
    double? allowance,
    int? durationMonths,
    int? durationDays,
    String? offDays,
    String? workingHours,
  }) async {
    await db
        .saveContract(
          memberId: memberId,
          payType: PayType.values.byName(payType),
          rate: rate,
        )
        .allowance(allowance)
        .durationMonths(durationMonths)
        .durationDays(durationDays)
        .offDays(offDays)
        .workingHours(workingHours)
        .execute();
  }

  static Future<List<LibraryTask>> fetchTaskLibrary() async {
    final result = await db.libraryTasks().execute();
    return result.data.libraryTasks;
  }

  /// Every task due on [day] in the household (owner only).
  static Future<List<HouseholdTask>> fetchHouseholdTasks({
    required String householdId,
    required DateTime day,
    bool generateRecurringTasks = true,
  }) async {
    if (generateRecurringTasks) {
      await generateRecurringTasksForDay(householdId: householdId, day: day);
    }
    final result = await db
        .householdTasksForDay(householdId: householdId, dueDate: day)
        .execute();
    return result.data.tasks;
  }

  /// Automatically generate recurring tasks that haven't been created yet for this day.
  static Future<void> generateRecurringTasksForDay({
    required String householdId,
    required DateTime day,
  }) async {
    final templatesResult =
        await db.activeTaskTemplates(householdId: householdId).execute();
    final templates = templatesResult.data.taskTemplates;

    final existingTasksResult = await db
        .householdTasksForDay(householdId: householdId, dueDate: day)
        .execute();
    final existingTaskTemplateIds =
        existingTasksResult.data.tasks.map((t) => t.template.id).toSet();

    for (final template in templates) {
      if (existingTaskTemplateIds.contains(template.id)) continue;

      bool shouldRun = false;
      if (template.recurrence.stringValue == 'daily') {
        shouldRun = true;
      }
      // (Add weekly/monthly logic here later if needed)

      if (shouldRun) {
        await db
            .createTaskFromTemplate(templateId: template.id, dueDate: day)
            .execute();
      }
    }
  }

  /// The signed-in staff member's own tasks due on [day].
  static Future<List<MyTask>> fetchMyTasks({
    required String householdId,
    required DateTime day,
    bool generateRecurringTasks = true,
  }) async {
    if (generateRecurringTasks) {
      await generateRecurringTasksForDay(householdId: householdId, day: day);
    }
    final result = await db.myTasksForDay(dueDate: day).execute();
    return result.data.tasks;
  }

  /// Owner adds a task for [day], assigned to the staff member
  /// [assignedToId] — or to nobody yet when that's null (see
  /// [assignDailyTask]). Pass either [libraryId] (a task from the shared
  /// library) or [customTitle], and optionally a [photoUrl] explaining the
  /// task (from [uploadTaskPhoto]).
  static Future<void> addDailyTask({
    required String householdId,
    String? assignedToId,
    required DateTime day,
    String? libraryId,
    String? customTitle,
    String? customTitleSi,
    String? customTitleTa,
    int? estMinutes,
    required String priority,
    String? photoUrl,
  }) async {
    await db
        .addDailyTask(
          householdId: householdId,
          dueDate: day,
          priority: TaskPriority.values.byName(priority),
        )
        .assignedToId(assignedToId)
        .libraryId(libraryId)
        .customTitle(customTitle)
        .customTitleSi(customTitleSi)
        .customTitleTa(customTitleTa)
        .estMinutes(estMinutes)
        .photoUrl(photoUrl)
        .execute();
  }

  /// Uploads a photo explaining a task (JPEG [bytes]) to Cloud Storage and
  /// returns its download URL, to pass to [addDailyTask] as `photoUrl`.
  static Future<String> uploadTaskPhoto({
    required String householdId,
    required Uint8List bytes,
  }) async {
    final name =
        '${DateTime.now().microsecondsSinceEpoch}_${Random().nextInt(1 << 32)}.jpg';
    final ref = storage.ref('households/$householdId/tasks/$name');
    await ref.putData(bytes, SettableMetadata(contentType: 'image/jpeg'));
    return ref.getDownloadURL();
  }

  /// Owner assigns a task to [assignedToId], or moves it to them from
  /// someone else. The task starts over as pending.
  static Future<void> assignDailyTask({
    required String taskId,
    required String assignedToId,
  }) async {
    await db.assignDailyTask(id: taskId, assignedToId: assignedToId).execute();
  }

  static Future<void> deleteDailyTask(String taskId) async {
    await db.deleteDailyTask(id: taskId).execute();
  }

  /// Staff member reports progress on their own task: [status] is one of
  /// 'started', 'done', 'need_help' or 'cant_do', and [cantDoReason] is
  /// required for 'cant_do' (and only then). [note] and [photoUrl] are an
  /// optional explanation for 'need_help' / 'cant_do' that the owner sees;
  /// [note] is also translated into each app language so the owner can read
  /// it in theirs. Also logged in TaskLog.
  static Future<void> updateMyTaskStatus({
    required String taskId,
    required String status,
    String? cantDoReason,
    String? note,
    String? photoUrl,
  }) async {
    String? noteEn;
    String? noteSi;
    String? noteTa;
    if (note != null && note.isNotEmpty) {
      final translator = GoogleTranslator();
      try {
        noteEn = (await translator.translate(note, to: 'en')).text;
        noteSi = (await translator.translate(note, to: 'si')).text;
        noteTa = (await translator.translate(note, to: 'ta')).text;
      } catch (e) {
        // Ignore translation errors and fall back to the original note
      }
    }
    await db
        .updateMyTaskStatus(
          id: taskId,
          status: TaskStatus.values.byName(status),
          action: TaskLogAction.values.byName(
            status == 'need_help' ? 'help' : status,
          ),
        )
        .cantDoReason(
          cantDoReason == null
              ? null
              : CantDoReason.values.byName(cantDoReason),
        )
        .note(note)
        .noteEn(noteEn)
        .noteSi(noteSi)
        .noteTa(noteTa)
        .photoUrl(photoUrl)
        .execute();
  }

  // ── Attendance and Leave Methods ──

  static Future<void> checkIn({
    required String memberId,
    required DateTime day,
    required String dayType,
  }) async {
    await db
        .checkIn(
          memberId: memberId,
          day: day,
          dayType: AttendanceDayType.values.byName(dayType),
        )
        .execute();
  }

  static Future<void> checkOut({
    required String memberId,
    required DateTime day,
    required double overtimeHours,
  }) async {
    await db
        .checkOut(
          memberId: memberId,
          day: day,
          overtimeHours: overtimeHours,
        )
        .execute();
  }

  static Timestamp _timestamp(DateTime time) {
    final ms = time.toUtc().millisecondsSinceEpoch;
    return Timestamp((ms % 1000) * 1000000, ms ~/ 1000);
  }

  /// Owner only: records a day for a staff member who didn't check in.
  static Future<void> addAttendanceRecord({
    required String memberId,
    required DateTime day,
    required DateTime checkIn,
    DateTime? checkOut,
    required String dayType,
    required double overtimeHours,
    String? note,
  }) async {
    await db
        .addAttendanceRecord(
          memberId: memberId,
          day: day,
          checkIn: _timestamp(checkIn),
          dayType: AttendanceDayType.values.byName(dayType),
          overtimeHours: overtimeHours,
        )
        .checkOut(checkOut == null ? null : _timestamp(checkOut))
        .note(note)
        .execute();
  }

  /// Owner only: corrects a recorded day. A null [checkOut] clears it.
  static Future<void> updateAttendanceRecord({
    required String id,
    required DateTime checkIn,
    DateTime? checkOut,
    required String dayType,
    required double overtimeHours,
    String? note,
  }) async {
    await db
        .updateAttendanceRecord(
          id: id,
          checkIn: _timestamp(checkIn),
          dayType: AttendanceDayType.values.byName(dayType),
          overtimeHours: overtimeHours,
        )
        .checkOut(checkOut == null ? null : _timestamp(checkOut))
        .note(note)
        .execute();
  }

  static Future<void> deleteAttendanceRecord(String id) async {
    await db.deleteAttendanceRecord(id: id).execute();
  }

  static Future<void> submitLeaveRequest({
    required String memberId,
    required DateTime fromDate,
    required DateTime toDate,
    required String leaveType,
    required bool isHalfDay,
    String? reason,
  }) async {
    await db
        .submitLeaveRequest(
          memberId: memberId,
          fromDate: fromDate,
          toDate: toDate,
          leaveType: LeaveType.values.byName(leaveType),
          isHalfDay: isHalfDay,
        )
        .reason(reason)
        .execute();
  }

  static Future<void> reviewLeaveRequest({
    required String id,
    required String status,
  }) async {
    await db
        .reviewLeaveRequest(
          id: id,
          status: LeaveStatus.values.byName(status),
        )
        .execute();
  }

  static Future<void> deleteLeaveRequest(String id) async {
    await db.deleteLeaveRequest(id: id).execute();
  }

  static Future<List<AttendanceRecord>> fetchMyAttendance() async {
    final result = await db.myAttendance().execute();
    return result.data.attendances;
  }

  static Future<List<HouseholdAttendance>> fetchHouseholdAttendance(
      String householdId) async {
    final result =
        await db.householdAttendance(householdId: householdId).execute();
    return result.data.attendances;
  }

  static Future<List<LeaveRequest>> fetchMyLeaveRequests() async {
    final result = await db.myLeaveRequests().execute();
    return result.data.leaveRequests;
  }

  static Future<List<HouseholdLeaveRequest>> fetchHouseholdLeaveRequests(
      String householdId) async {
    final result =
        await db.householdLeaveRequests(householdId: householdId).execute();
    return result.data.leaveRequests;
  }

  static Future<List<MySalaryPayment>> fetchMySalaryPayments() async {
    final result = await db.mySalaryPayments().execute();
    return result.data.salaryPayments;
  }

  static Future<List<HouseholdSalaryPayment>> fetchHouseholdSalaryPayments(
    String householdId,
  ) async {
    final result =
        await db.householdSalaryPayments(householdId: householdId).execute();
    return result.data.salaryPayments;
  }

  static Future<void> scheduleSalaryPayment({
    required String memberId,
    required double amount,
    required DateTime paymentDate,
    String? note,
  }) async {
    await db
        .scheduleSalaryPayment(
          memberId: memberId,
          amount: amount,
          paymentDate: paymentDate,
        )
        .note(note)
        .execute();
  }

  static Future<void> markSalaryPaymentPaid({
    required String id,
    required DateTime paymentDate,
    required String method,
  }) async {
    final month =
        '${paymentDate.year}-${paymentDate.month.toString().padLeft(2, '0')}';
    await db
        .markSalaryPaymentPaid(
          id: id,
          month: month,
          method: PaymentMethod.values.byName(method),
        )
        .execute();
  }

  static Future<List<MyAdvanceRequest>> fetchMyAdvanceRequests() async {
    final result = await db.myAdvanceRequests().execute();
    return result.data.advanceRequests;
  }

  static Future<List<HouseholdAdvanceRequest>> fetchHouseholdAdvanceRequests(
    String householdId,
  ) async {
    final result =
        await db.householdAdvanceRequests(householdId: householdId).execute();
    return result.data.advanceRequests;
  }

  static Future<void> requestAdvance({
    required String memberId,
    required double amount,
    String? reason,
  }) async {
    await db
        .requestAdvance(memberId: memberId, amount: amount)
        .reason(reason)
        .execute();
  }

  static Future<void> reviewAdvanceRequest({
    required String id,
    required String status,
  }) async {
    switch (AdvanceRequestStatus.values.byName(status)) {
      case AdvanceRequestStatus.approved:
        final now = DateTime.now();
        final month = '${now.year}-${now.month.toString().padLeft(2, '0')}';
        await db.approveAdvanceRequest(id: id, month: month).execute();
      case AdvanceRequestStatus.rejected:
        await db.rejectAdvanceRequest(id: id).execute();
      case AdvanceRequestStatus.pending:
        throw ArgumentError.value(
            status, 'status', 'Must be approved or rejected');
    }
  }

  // --- Groceries ---

  static Future<List<GetGroceryItemsGroceryItems>> fetchGroceryItems(
      String householdId) async {
    final result = await db.getGroceryItems(householdId: householdId).execute();
    return result.data.groceryItems;
  }

  /// Live view of the household's shared grocery list: the server pushes a
  /// fresh result whenever the owner or any maid adds, ticks or removes an
  /// item.
  static Stream<List<GetGroceryItemsGroceryItems>> watchGroceryItems(
      String householdId) {
    return db
        .getGroceryItems(householdId: householdId)
        .ref()
        .subscribe()
        .map((result) => result.data.groceryItems);
  }

  static Future<void> addGroceryItem({
    required String householdId,
    required String nameEn,
    String? nameSi,
    String? nameTa,
  }) async {
    await db
        .addGroceryItem(householdId: householdId, nameEn: nameEn)
        .nameSi(nameSi)
        .nameTa(nameTa)
        .execute();
  }

  static Future<void> updateGroceryItemStatus({
    required String id,
    required String householdId,
    required bool isBought,
  }) async {
    await db
        .updateGroceryItemStatus(
            id: id, householdId: householdId, isBought: isBought)
        .execute();
  }

  static Future<void> deleteGroceryItem({
    required String id,
    required String householdId,
  }) async {
    await db.deleteGroceryItem(id: id, householdId: householdId).execute();
  }
}
