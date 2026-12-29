import 'dart:async';

import 'package:firebase_data_connect/firebase_data_connect.dart'
    show Timestamp;
import 'package:material_ui/material_ui.dart';

import '../../core/app_data.dart';
import '../../core/app_language.dart';
import '../../core/app_route_observer.dart';
import '../../core/chat_read_state.dart';
import '../../core/strings.dart';
import '../../dataconnect_generated/sahakara.dart'
    show ChatMessagesChatMessages, ChatMessagesChatMessagesSender;
import 'chat_unread_badge.dart';

class ChatListScreen extends StatefulWidget {
  final LanguageController lang;
  final Profile profile;
  final Membership membership;

  const ChatListScreen({
    super.key,
    required this.lang,
    required this.profile,
    required this.membership,
  });

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> with RouteAware {
  late Stream<List<ChatThreadRow>> _threads;
  late Stream<List<ChatContact>> _contacts;
  ModalRoute<dynamic>? _observedRoute;
  bool _active = true;
  String? _openingContactId;

  @override
  void initState() {
    super.initState();
    _loadStreams();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == _observedRoute) return;
    if (_observedRoute != null) appRouteObserver.unsubscribe(this);
    _observedRoute = route;
    if (route != null) appRouteObserver.subscribe(this, route);
  }

  @override
  void didPushNext() => _pauseStreams();

  @override
  void didPopNext() => _resumeStreams();

  void _pauseStreams() {
    if (!_active) return;
    _active = false;
    setState(() {
      _threads = const Stream<List<ChatThreadRow>>.empty();
      _contacts = const Stream<List<ChatContact>>.empty();
    });
  }

  void _resumeStreams() {
    if (_active) return;
    _active = true;
    setState(_loadStreams);
  }

  void _loadStreams() {
    _threads = AppData.watchMyChatThreads();
    _contacts = AppData.watchMyChatContacts();
  }

  void _retry() {
    setState(_loadStreams);
  }

  @override
  void dispose() {
    appRouteObserver.unsubscribe(this);
    super.dispose();
  }

  Future<void> _openContact(String userId, String name) async {
    if (_openingContactId != null) return;
    setState(() => _openingContactId = userId);

    try {
      final isOwner = widget.membership.role.stringValue == 'owner';
      final threadId = await AppData.getOrCreateChatThread(
        ownerId: isOwner ? widget.profile.id : userId,
        maidId: isOwner ? userId : widget.profile.id,
      );
      if (!mounted) return;
      await _pushChat(threadId, name);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
    } finally {
      if (mounted) setState(() => _openingContactId = null);
    }
  }

  Future<void> _openThread(ChatThreadRow thread) async {
    final otherUserName = thread.owner.id == widget.profile.id
        ? thread.maid.name
        : thread.owner.name;
    await _pushChat(thread.id, otherUserName);
  }

  Future<void> _pushChat(String threadId, String otherUserName) async {
    try {
      await ChatReadState.markThreadRead(
        profileId: widget.profile.id,
        threadId: threadId,
      );
    } catch (error) {
      debugPrint('Could not mark chat as read before opening: $error');
    }
    if (!mounted) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => ChatScreen(
          threadId: threadId,
          currentUserId: widget.profile.id,
          otherUserName: otherUserName,
          lang: widget.lang,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: widget.lang,
      builder: (context, lang, _) => Scaffold(
        appBar: AppBar(title: Text(Strings.of('chat', lang))),
        body: StreamBuilder<List<ChatThreadRow>>(
          stream: _threads,
          builder: (context, threadSnapshot) {
            if (threadSnapshot.hasError) {
              return _ErrorMessage(
                error: threadSnapshot.error!,
                onRetry: _retry,
              );
            }
            if (!threadSnapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final threads = threadSnapshot.data!;
            return StreamBuilder<List<ChatContact>>(
              stream: _contacts,
              builder: (context, contactSnapshot) {
                if (contactSnapshot.hasError) {
                  return _ErrorMessage(
                    error: contactSnapshot.error!,
                    onRetry: _retry,
                  );
                }
                if (!contactSnapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final existingPeers = <String>{
                  for (final thread in threads)
                    thread.owner.id == widget.profile.id
                        ? thread.maid.id
                        : thread.owner.id,
                };
                final contacts = contactSnapshot.data!
                    .where((contact) => !existingPeers.contains(contact.id))
                    .toList();

                if (threads.isEmpty && contacts.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        Strings.of('noChats', lang),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                return ListView(
                  children: [
                    for (final thread in threads)
                      ValueListenableBuilder<Set<String>>(
                        valueListenable: ChatReadState.unreadThreadIds,
                        builder: (context, unreadThreads, _) {
                          final previewCutoff = DateTime.now()
                              .toUtc()
                              .subtract(const Duration(days: 7));
                          final latest = thread.chatMessages_on_thread
                              .where(
                                (message) => message.createdAt
                                    .toDateTime()
                                    .isAfter(previewCutoff),
                              )
                              .firstOrNull;
                          final peerName = thread.owner.id == widget.profile.id
                              ? thread.maid.name
                              : thread.owner.name;
                          final preview = latest == null
                              ? null
                              : latest.sender.id == widget.profile.id
                                  ? 'You: ${latest.body}'
                                  : latest.body;
                          return ListTile(
                            leading: ChatUnreadBadge(
                              show: unreadThreads.contains(thread.id),
                              child: const CircleAvatar(
                                child: Icon(Icons.person_outline),
                              ),
                            ),
                            title: Text(peerName),
                            subtitle: preview == null
                                ? null
                                : Text(
                                    preview,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (latest != null) ...[
                                  Text(
                                    _formatTime(latest.createdAt),
                                    style: TextStyle(
                                      color: unreadThreads.contains(thread.id)
                                          ? Theme.of(context).colorScheme.error
                                          : null,
                                      fontWeight:
                                          unreadThreads.contains(thread.id)
                                              ? FontWeight.w700
                                              : null,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                ],
                                Icon(
                                  Icons.chevron_right,
                                  color: unreadThreads.contains(thread.id)
                                      ? Theme.of(context).colorScheme.error
                                      : null,
                                ),
                              ],
                            ),
                            onTap: () => _openThread(thread),
                          );
                        },
                      ),
                    if (contacts.isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                        child: Text(
                          Strings.of('newChat', lang),
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      for (final contact in contacts)
                        ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.person_add_alt_1_outlined),
                          ),
                          title: Text(contact.name),
                          trailing: _openingContactId == contact.id
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.chevron_right),
                          onTap: () => _openContact(contact.id, contact.name),
                        ),
                    ],
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class ChatScreen extends StatefulWidget {
  final String threadId;
  final String currentUserId;
  final String otherUserName;
  final LanguageController lang;

  const ChatScreen({
    super.key,
    required this.threadId,
    required this.currentUserId,
    required this.otherUserName,
    required this.lang,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with RouteAware {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  StreamSubscription<List<ChatMessageRow>>? _messageSubscription;
  Timer? _expiryTimer;
  ModalRoute<dynamic>? _observedRoute;
  List<ChatMessageRow> _messages = [];
  List<ChatMessageRow> _allMessages = [];
  final List<ChatMessageRow> _optimisticMessages = [];
  final Set<String> _sendingMessageIds = {};
  Object? _loadError;
  bool _loadingMessages = true;
  bool _sending = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == _observedRoute) return;
    if (_observedRoute != null) appRouteObserver.unsubscribe(this);
    _observedRoute = route;
    if (route != null) appRouteObserver.subscribe(this, route);
  }

  @override
  void didPush() => _subscribeToMessages();

  @override
  void didPushNext() {
    _expiryTimer?.cancel();
    _expiryTimer = null;
    _stopMessageSubscription();
  }

  @override
  void didPopNext() {
    _applyMessageWindow();
    _subscribeToMessages();
  }

  void _stopMessageSubscription() {
    final subscription = _messageSubscription;
    _messageSubscription = null;
    if (subscription != null) unawaited(subscription.cancel());
  }

  void _subscribeToMessages() {
    _stopMessageSubscription();
    setState(() {
      _loadError = null;
      _loadingMessages = _allMessages.isEmpty && _optimisticMessages.isEmpty;
    });
    _messageSubscription = AppData.watchChatMessages(widget.threadId).listen(
      _onMessages,
      onError: (Object error, StackTrace stackTrace) {
        if (mounted) {
          setState(() {
            _loadError = error;
            _loadingMessages = false;
          });
        }
      },
    );
  }

  void _onMessages(List<ChatMessageRow> messages) {
    if (!mounted) return;
    final previousLatestId = _allMessages.isEmpty ? null : _allMessages.last.id;
    final pendingCount = _optimisticMessages.length;
    for (final message in messages) {
      final pendingIndex = _optimisticMessages.indexWhere(
        (pending) =>
            pending.sender.id == message.sender.id &&
            pending.body == message.body &&
            (pending.createdAt
                        .toDateTime()
                        .difference(message.createdAt.toDateTime())
                        .inSeconds)
                    .abs() <
                120,
      );
      if (pendingIndex != -1) {
        final pending = _optimisticMessages.removeAt(pendingIndex);
        _sendingMessageIds.remove(pending.id);
      }
    }
    var unchanged = messages.length == _allMessages.length;
    for (var index = 0; unchanged && index < messages.length; index++) {
      unchanged = messages[index].id == _allMessages[index].id &&
          messages[index].body == _allMessages[index].body &&
          messages[index].createdAt == _allMessages[index].createdAt;
    }
    if (unchanged &&
        pendingCount == _optimisticMessages.length &&
        !_loadingMessages &&
        _loadError == null) {
      return;
    }

    _allMessages = messages;
    _applyMessageWindow();
    if (messages.isNotEmpty && messages.last.id != previousLatestId) {
      ChatReadState.markThreadRead(
        profileId: widget.currentUserId,
        threadId: widget.threadId,
        through: messages.last.createdAt.toDateTime(),
      ).catchError((Object error, StackTrace stackTrace) {
        debugPrint('Could not mark chat as read: $error');
      });
    }
  }

  void _applyMessageWindow() {
    if (!mounted) return;
    final cutoff = DateTime.now().toUtc().subtract(const Duration(days: 7));
    _expiryTimer?.cancel();
    final now = DateTime.now();
    DateTime? nextExpiry;
    for (final message in _allMessages) {
      final expiresAt =
          message.createdAt.toDateTime().add(const Duration(days: 7));
      if (expiresAt.isAfter(now) &&
          (nextExpiry == null || expiresAt.isBefore(nextExpiry))) {
        nextExpiry = expiresAt;
      }
    }
    if (nextExpiry != null) {
      _expiryTimer = Timer(nextExpiry.difference(now), _applyMessageWindow);
    }

    setState(() {
      final visibleMessages = _allMessages
          .where((message) => message.createdAt.toDateTime().isAfter(cutoff))
          .toList();
      final visiblePending = _optimisticMessages
          .where((message) => message.createdAt.toDateTime().isAfter(cutoff));
      _messages = [...visibleMessages, ...visiblePending]..sort(
          (left, right) => left.createdAt
              .toDateTime()
              .compareTo(right.createdAt.toDateTime()),
        );
      _loadError = null;
      _loadingMessages = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  Future<void> _sendMessage() async {
    final body = _messageController.text.trim();
    if (body.isEmpty || _sending) return;

    final localId = 'local-${DateTime.now().microsecondsSinceEpoch}';
    final sentAt = DateTime.now().toUtc();
    final optimistic = ChatMessagesChatMessages(
      id: localId,
      body: body,
      createdAt: Timestamp.fromJson(sentAt.toIso8601String()),
      sender: ChatMessagesChatMessagesSender(id: widget.currentUserId),
    );
    setState(() {
      _sending = true;
      _optimisticMessages.add(optimistic);
      _sendingMessageIds.add(localId);
    });
    _messageController.clear();
    _applyMessageWindow();
    try {
      await AppData.sendChatMessage(
        threadId: widget.threadId,
        body: body,
      );
      if (mounted) {
        _sendingMessageIds.remove(localId);
        unawaited(_refreshMessagesAfterSend());
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          _optimisticMessages.removeWhere((message) => message.id == localId);
          _sendingMessageIds.remove(localId);
          if (_messageController.text.isEmpty) _messageController.text = body;
        });
      }
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(error.toString())));
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _refreshMessagesAfterSend() async {
    try {
      final messages = await AppData.fetchChatMessages(widget.threadId);
      if (mounted) _onMessages(messages);
    } catch (error, stackTrace) {
      debugPrint('Could not refresh chat after sending: $error\n$stackTrace');
    }
  }

  @override
  void dispose() {
    appRouteObserver.unsubscribe(this);
    _expiryTimer?.cancel();
    _stopMessageSubscription();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: widget.lang,
      builder: (context, lang, _) => Scaffold(
        appBar: AppBar(title: Text(widget.otherUserName)),
        body: Column(
          children: [
            if (_loadError != null)
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text(
                      _loadError.toString(),
                      style:
                          TextStyle(color: Theme.of(context).colorScheme.error),
                    ),
                    TextButton.icon(
                      onPressed: _subscribeToMessages,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            Expanded(
              child: _loadingMessages
                  ? const Center(child: CircularProgressIndicator())
                  : _messages.isEmpty && _loadError == null
                      ? Center(
                          child: Text(Strings.of('messagesDisappear', lang)),
                        )
                      : ListView.builder(
                          controller: _scrollController,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 16,
                          ),
                          itemCount: _messages.length,
                          itemBuilder: (context, index) {
                            final message = _messages[index];
                            return _MessageBubble(
                              message: message,
                              isMine: message.sender.id == widget.currentUserId,
                              isSending:
                                  _sendingMessageIds.contains(message.id),
                            );
                          },
                        ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        minLines: 1,
                        maxLines: 4,
                        maxLength: 4000,
                        textCapitalization: TextCapitalization.sentences,
                        onSubmitted: (_) => _sendMessage(),
                        decoration: InputDecoration(
                          hintText: Strings.of('messageHint', lang),
                          counterText: '',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filled(
                      tooltip: Strings.of('send', lang),
                      onPressed: _sending ? null : _sendMessage,
                      icon: _sending
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.send),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessageRow message;
  final bool isMine;
  final bool isSending;

  const _MessageBubble({
    required this.message,
    required this.isMine,
    required this.isSending,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final time = _formatTime(message.createdAt);
    final background = isMine ? scheme.secondary : scheme.surface;
    final foreground = isMine ? scheme.onSecondary : scheme.onSurface;

    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints:
            BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.78),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.fromLTRB(12, 8, 10, 6),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMine ? 16 : 4),
            bottomRight: Radius.circular(isMine ? 4 : 16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(message.body, style: TextStyle(color: foreground)),
            ),
            const SizedBox(height: 3),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  time,
                  style: TextStyle(
                    color: foreground.withValues(alpha: 0.7),
                    fontSize: 10,
                  ),
                ),
                if (isMine) ...[
                  const SizedBox(width: 4),
                  Icon(
                    isSending ? Icons.schedule : Icons.done,
                    size: 12,
                    color: foreground.withValues(alpha: 0.7),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorMessage extends StatelessWidget {
  final Object error;
  final VoidCallback onRetry;

  const _ErrorMessage({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(error.toString(), textAlign: TextAlign.center),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
}

String _formatTime(Timestamp timestamp) {
  final date = timestamp.toDateTime().toLocal();
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}
