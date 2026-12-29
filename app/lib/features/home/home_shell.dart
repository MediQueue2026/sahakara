import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/app_data.dart';
import '../../core/app_language.dart';
import '../../core/app_route_observer.dart';
import '../../core/chat_read_state.dart';
import '../../core/fcm_service.dart';
import '../../core/glass.dart';
import '../../core/strings.dart';
import '../../core/theme.dart';
import '../../core/transitions.dart';
import '../contract/contract_detail_screen.dart';
import '../contract/contract_screen.dart';
import '../chat/chat_screens.dart';
import '../chat/chat_unread_badge.dart';
import '../settings/settings_screen.dart';
import '../tasks/daily_tasks_screen.dart';
import '../tasks/my_tasks_screen.dart';
import '../attendance/attendance_tab.dart';
import '../payroll/payroll_screen.dart';
import '../grocery/grocery_list_screen.dart';
import 'household_tab.dart';

/// Bottom-nav shell shown once a signed-in user has a household. The owner
/// and staff get different tabs:
/// - owner: Household, Daily tasks, Contracts, Attendance and Pay
/// - staff: My tasks, My contract and requests, Attendance and Pay
/// Settings opens from the gear in the top bar, which every tab shares.
class HomeShell extends StatefulWidget {
  final LanguageController lang;
  final Profile profile;
  final Membership membership;
  final ValueChanged<String> onHouseholdAccepted;

  /// Opens the profile over the shell straight away, for a maid who has
  /// just signed up.
  final bool openProfileOnStart;

  const HomeShell({
    super.key,
    required this.lang,
    required this.profile,
    required this.membership,
    required this.onHouseholdAccepted,
    this.openProfileOnStart = false,
  });

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> with RouteAware {
  int _index = 0;
  StreamSubscription<List<ChatThreadRow>>? _chatThreadsSubscription;
  ModalRoute<dynamic>? _observedRoute;

  @override
  void initState() {
    super.initState();
    FcmService.setTaskNavigationHandler(_openTasksTab);
    if (widget.openProfileOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _openSettings(widget.lang.value, welcome: true);
      });
    }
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
  void didPush() => _startChatUnreadWatch();

  @override
  void didPushNext() => _stopChatUnreadWatch();

  @override
  void didPopNext() => _startChatUnreadWatch();

  void _startChatUnreadWatch() {
    if (_chatThreadsSubscription != null) return;
    _chatThreadsSubscription = AppData.watchMyChatThreads().listen(
      (threads) {
        ChatReadState.refresh(
          profileId: widget.profile.id,
          threads: threads,
        ).catchError((Object error, StackTrace stackTrace) {
          debugPrint('Could not refresh chat unread state: $error');
        });
      },
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('Could not watch chat unread state: $error');
      },
    );
  }

  void _stopChatUnreadWatch() {
    final subscription = _chatThreadsSubscription;
    _chatThreadsSubscription = null;
    if (subscription != null) unawaited(subscription.cancel());
  }

  @override
  void dispose() {
    appRouteObserver.unsubscribe(this);
    FcmService.setTaskNavigationHandler(null);
    _stopChatUnreadWatch();
    super.dispose();
  }

  void _openTasksTab() {
    if (!mounted) return;
    setState(() {
      _index = widget.membership.role.stringValue == 'owner' ? 1 : 0;
    });
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final isStaff = widget.membership.role.stringValue != 'owner';
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: widget.lang,
      builder: (context, lang, _) {
        final isOwner = widget.membership.role.stringValue == 'owner';
        final tabs = isOwner ? _ownerTabs(lang) : _staffTabs(lang);
        // The tab count differs by role, so keep the index in range.
        final index = _index < tabs.length ? _index : 0;

        return Scaffold(
          // On iOS the tab bar is frosted glass floating over the page, so
          // the page runs underneath it.
          extendBody: useGlassEffect,
          appBar: AppBar(
            title: FadeThroughSwitcher(
              alignment: AlignmentDirectional.centerStart,
              child: Text(tabs[index].label, key: ValueKey(index)),
            ),
            actions: [
              IconButton(
                tooltip: Strings.of('chat', lang),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => ChatListScreen(
                      lang: widget.lang,
                      profile: widget.profile,
                      membership: widget.membership,
                    ),
                  ),
                ),
                icon: ValueListenableBuilder<Set<String>>(
                  valueListenable: ChatReadState.unreadThreadIds,
                  builder: (context, unreadThreads, _) => Semantics(
                    label: unreadThreads.isEmpty
                        ? Strings.of('chat', lang)
                        : Strings.of('chatUnread', lang),
                    child: ChatUnreadBadge(
                      show: unreadThreads.isNotEmpty,
                      child: const Icon(Icons.chat_bubble_outline),
                    ),
                  ),
                ),
              ),
              IconButton(
                tooltip: Strings.of('settings', lang),
                onPressed: () => _openSettings(lang),
                icon: const Icon(Icons.settings_outlined),
              ),
            ],
          ),
          body: _ClearOfBar(
            child: FadeThroughSwitcher(
              child:
                  KeyedSubtree(key: ValueKey(index), child: tabs[index].page),
            ),
          ),
          bottomNavigationBar: _BottomBar(
            selectedIndex: index,
            onSelected: (i) => setState(() => _index = i),
            items: [
              for (var i = 0; i < tabs.length; i++)
                _BottomBarItem(
                  label: tabs[i].label,
                  icon: _tabIcon(
                    i == index ? tabs[i].selectedIcon : tabs[i].icon,
                    isStaff && i == 1,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  void _openSettings(AppLanguage lang, {bool welcome = false}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(Strings.of('settings', lang))),
          body: SettingsScreen(
            lang: widget.lang,
            profile: widget.profile,
            welcome: welcome,
          ),
        ),
      ),
    );
  }

  Widget _tabIcon(IconData iconData, bool showRequestsBadge) {
    final icon = Icon(iconData);
    if (!showRequestsBadge) return icon;
    return FutureBuilder<List<HouseholdInvite>>(
      future: AppData.fetchMyHouseholdInvites(),
      builder: (context, snapshot) {
        final count = snapshot.data?.length ?? 0;
        if (count == 0) return icon;
        return Badge(
          backgroundColor: Theme.of(context).colorScheme.error,
          textColor: Theme.of(context).colorScheme.onError,
          label: Text('$count'),
          child: icon,
        );
      },
    );
  }

  List<_Tab> _ownerTabs(AppLanguage lang) => [
        _Tab(
          Icons.home_outlined,
          Icons.home,
          Strings.of('household', lang),
          HouseholdTab(
            lang: widget.lang,
            membership: widget.membership,
            profile: widget.profile,
          ),
        ),
        _Tab(
          Icons.task_alt,
          Icons.check_circle,
          Strings.of('dailyTasks', lang),
          DailyTasksScreen(lang: widget.lang, membership: widget.membership),
        ),
        _Tab(
          Icons.description_outlined,
          Icons.description,
          Strings.of('contract', lang),
          ContractScreen(lang: widget.lang, membership: widget.membership),
        ),
        _Tab(
          Icons.event_available,
          Icons.event_available,
          Strings.of('attendance', lang),
          AttendanceTab(
              lang: widget.lang,
              membership: widget.membership,
              profile: widget.profile),
        ),
        _Tab(
          Icons.payments_outlined,
          Icons.payments,
          Strings.of('pay', lang),
          PayrollScreen(lang: widget.lang, membership: widget.membership),
        ),
        _Tab(
          Icons.shopping_cart_outlined,
          Icons.shopping_cart,
          lang == AppLanguage.si
              ? 'බඩු ලැයිස්තුව'
              : lang == AppLanguage.ta
                  ? 'பொருட்கள் பட்டியல்'
                  : 'Groceries',
          GroceryListScreen(
              householdId: widget.membership.household.id, lang: widget.lang),
        ),
      ];

  List<_Tab> _staffTabs(AppLanguage lang) {
    // A maid with no household yet has nothing to show outside My contract,
    // which lists the owners' requests, so the other tabs say so instead.
    Widget gate(Widget page) => widget.membership.isUnassigned
        ? _NotAssignedYet(
            lang: lang,
            onViewRequests: () => setState(() => _index = _contractTab),
          )
        : page;

    return [
      _Tab(
        Icons.checklist,
        Icons.checklist,
        Strings.of('myTasks', lang),
        gate(MyTasksScreen(
          lang: widget.lang,
          profile: widget.profile,
          membership: widget.membership,
          readOnly: !widget.membership.active ||
              widget.membership.status.stringValue != 'accepted',
        )),
      ),
      _Tab(
        Icons.description_outlined,
        Icons.description,
        Strings.of('myContract', lang),
        ContractDetailScreen(
          lang: widget.lang,
          memberId: widget.membership.id,
          memberName: widget.profile.name,
          editable: false,
          profile: widget.profile,
          showMissingContract: widget.membership.active,
          showAppBar: false,
          onHouseholdAccepted: widget.onHouseholdAccepted,
        ),
      ),
      _Tab(
        Icons.event_available,
        Icons.event_available,
        Strings.of('attendance', lang),
        gate(AttendanceTab(
            lang: widget.lang,
            membership: widget.membership,
            profile: widget.profile,
            readOnly: !widget.membership.active ||
                widget.membership.status.stringValue != 'accepted')),
      ),
      _Tab(
        Icons.payments_outlined,
        Icons.payments,
        Strings.of('pay', lang),
        gate(PayrollScreen(
          lang: widget.lang,
          membership: widget.membership,
          readOnly: !widget.membership.active ||
              widget.membership.status.stringValue != 'accepted',
        )),
      ),
      _Tab(
        Icons.shopping_cart_outlined,
        Icons.shopping_cart,
        lang == AppLanguage.si
            ? 'බඩු ලැයිස්තුව'
            : lang == AppLanguage.ta
                ? 'பொருட்கள் பட்டியல்'
                : 'Groceries',
        gate(GroceryListScreen(
          householdId: widget.membership.household.id,
          lang: widget.lang,
          readOnly: !widget.membership.active ||
              widget.membership.status.stringValue != 'accepted',
        )),
      ),
    ];
  }

  // Index of My contract in [_staffTabs].
  static const _contractTab = 1;
}

class _Tab {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final Widget page;

  const _Tab(this.icon, this.selectedIcon, this.label, this.page);
}

class _BottomBarItem {
  final Widget icon;
  final String label;

  const _BottomBarItem({required this.icon, required this.label});
}

/// Passes the space the floating glass bar takes up on to the page as view
/// padding too, so a page's own add button rises above the bar instead of
/// sitting under it. With `extendBody`, [Scaffold] already reports that space
/// as the body's bottom padding.
class _ClearOfBar extends StatelessWidget {
  final Widget child;

  const _ClearOfBar({required this.child});

  @override
  Widget build(BuildContext context) {
    if (!useGlassEffect) return child;
    final media = MediaQuery.of(context);
    return MediaQuery(
      data: media.copyWith(
        viewPadding: media.viewPadding.copyWith(bottom: media.padding.bottom),
      ),
      child: child,
    );
  }
}

/// The gold tab bar along the bottom. On iOS it floats as frosted glass. Built by hand rather than with
/// [NavigationBar] so that six tabs fit on a phone: labels shrink to fit
/// instead of being cut off, which matters for the longer Sinhala and Tamil
/// labels.
class _BottomBar extends StatelessWidget {
  final List<_BottomBarItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const _BottomBar({
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final buttons = Row(
      children: [
        for (var i = 0; i < items.length; i++)
          Expanded(
            child: _BottomBarButton(
              item: items[i],
              selected: i == selectedIndex,
              onTap: () => onSelected(i),
            ),
          ),
      ],
    );

    if (useGlassEffect) {
      // Sits a little into the home-indicator area, as iOS's own bars do.
      final bottomGap =
          math.max(10.0, MediaQuery.viewPaddingOf(context).bottom - 14);
      return Padding(
        padding: EdgeInsets.fromLTRB(12, 0, 12, bottomGap),
        child: GlassPanel(
          tint: brandGold,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(4, 8, 4, 6),
            child: buttons,
          ),
        ),
      );
    }

    return Container(
      decoration: const BoxDecoration(
        color: brandGold,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 8, 4, 6),
          child: buttons,
        ),
      ),
    );
  }
}

class _BottomBarButton extends StatelessWidget {
  final _BottomBarItem item;
  final bool selected;
  final VoidCallback onTap;

  const _BottomBarButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                width: selected ? 52 : 40,
                height: 30,
                decoration: BoxDecoration(
                  color: selected ? brandMaroon : Colors.transparent,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: IconTheme(
                  data: IconThemeData(
                    size: 22,
                    color: selected ? Colors.white : Colors.black87,
                  ),
                  child: Center(child: item.icon),
                ),
              ),
              const SizedBox(height: 4),
              SizedBox(
                height: 16,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    item.label,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: selected ? brandMaroon : Colors.black87,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Stands in for a maid tab while the account has no household yet.
class _NotAssignedYet extends StatelessWidget {
  final AppLanguage lang;
  final VoidCallback onViewRequests;

  const _NotAssignedYet({required this.lang, required this.onViewRequests});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.hourglass_empty, size: 48, color: mutedText),
              const SizedBox(height: 16),
              Text(
                Strings.of('notAssignedYet', lang),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              Text(
                Strings.of('notAssignedYetBody', lang),
                textAlign: TextAlign.center,
                style: const TextStyle(color: mutedText),
              ),
              const SizedBox(height: 24),
              FilledButton.tonal(
                onPressed: onViewRequests,
                child: Text(Strings.of('viewRequests', lang)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
