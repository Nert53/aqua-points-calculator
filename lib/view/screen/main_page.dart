import 'package:fina_points_calculator/utils/shared_preference_service.dart';
import 'package:fina_points_calculator/view/widget/info_snackbar.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:fina_points_calculator/l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:fina_points_calculator/utils/constants.dart';

class MainPage extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const MainPage({super.key, required this.navigationShell});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  void _selectScreen(int index) {
    // Firebase Analytics based on selected screen
    if (index == 1) {
      FirebaseAnalytics.instance.logEvent(
          name: 'records_screen_selected',
          parameters: {'time': DateTime.now().toString()});
    }
    if (index == 2) {
      FirebaseAnalytics.instance.logEvent(
          name: 'limits_screen_selected',
          parameters: {'time': DateTime.now().toString()});
    }

    // tapping the already selected tab returns to its first screen
    // (e.g. from Table base times back to Settings)
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
  }

  /// True when a page was pushed on top of the current tab
  /// (e.g. Settings -> Table base times), so the app bar shows a back button.
  bool _hasPushedPage(BuildContext context) {
    final matches =
        GoRouter.of(context).routerDelegate.currentConfiguration.matches;
    if (matches.isEmpty) return false;
    RouteMatchBase walker = matches.last;
    while (walker is ShellRouteMatch) {
      if (walker.matches.length > 1) return true;
      walker = walker.matches.last;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    bool displayNavigationRail = MediaQuery.of(context).size.width > 800
        ? true
        : false; // navigation bar will appear on wide screens instead of bottom bar
    bool extendedNaviagtionRail = MediaQuery.of(context).size.width > 1200
        ? true
        : false; // extended nav rail will appear only on REALLY wide screens (pc, laptops)
    bool showRecordsUpdateDate =
        extendedNaviagtionRail && widget.navigationShell.currentIndex == 1;
    bool showBaseTimeUpdateDate =
        extendedNaviagtionRail && widget.navigationShell.currentIndex == 0;
    bool showHideKeyboardButton = MediaQuery.of(context).viewInsets.bottom > 0;
    bool showBackButton = _hasPushedPage(context);

    return Scaffold(
        appBar: AppBar(
          leading: showBackButton
              ? IconButton(
                  icon: Icon(Icons.adaptive.arrow_back),
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  onPressed: () => context.pop(),
                )
              : null,
          title: const Text('Aqua Points Calculator'),
          actions: [
            if (showHideKeyboardButton)
              IconButton(
                icon: Icon(Icons.keyboard_hide_outlined,
                    color: Theme.of(context).iconTheme.color),
                onPressed: () {
                  FocusScope.of(context).unfocus();
                },
              ),
            if (widget.navigationShell.currentIndex == 1 ||
                widget.navigationShell.currentIndex == 2)
              IconButton(
                icon: widget.navigationShell.currentIndex == 1
                    ? Icon(Icons.touch_app_outlined,
                        color: Theme.of(context).iconTheme.color)
                    : SvgPicture.asset(
                        'assets/icons/quick_reference.svg',
                        width: 24,
                        height: 24,
                        colorFilter: ColorFilter.mode(
                          Theme.of(context).iconTheme.color!,
                          BlendMode.srcIn,
                        ),
                      ),
                onPressed: () {
                  widget.navigationShell.currentIndex == 1
                      ? showInfoSnackbar(
                          context, AppLocalizations.of(context)!.splitsInfo)
                      : showInfoSnackbar(
                          context, AppLocalizations.of(context)!.limitsInfo);
                },
              ),
          ],
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          centerTitle: displayNavigationRail ? false : true,
        ),
        bottomNavigationBar: !displayNavigationRail
            ? NavigationBar(
                selectedIndex: widget.navigationShell.currentIndex,
                onDestinationSelected: _selectScreen,
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.calculate_outlined),
                    selectedIcon: const Icon(Icons.calculate),
                    label: AppLocalizations.of(context)!.calculator,
                    tooltip: 'Opens calculator.',
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.star_outline),
                    selectedIcon: const Icon(Icons.star),
                    label: AppLocalizations.of(context)!.records,
                    tooltip: 'Opens world records list.',
                  ),
                  NavigationDestination(
                      icon: Icon(Icons.timer_outlined),
                      selectedIcon: Icon(Icons.timer),
                      label: AppLocalizations.of(context)!.limits,
                      tooltip: 'Opens limits for worlds.'),
                  NavigationDestination(
                    icon: const Icon(Icons.settings_outlined),
                    selectedIcon: const Icon(Icons.settings),
                    label: AppLocalizations.of(context)!.settings,
                    tooltip: 'Opens settings.',
                  ),
                ],
              )
            : null,
        body: Row(
          children: [
            if (displayNavigationRail)
              NavigationRail(
                destinations: [
                  NavigationRailDestination(
                    icon: const Icon(Icons.calculate_outlined),
                    selectedIcon: const Icon(Icons.calculate),
                    label: Text(AppLocalizations.of(context)!.calculator),
                  ),
                  NavigationRailDestination(
                      icon: const Icon(Icons.view_list_outlined),
                      label: Text(AppLocalizations.of(context)!.records),
                      selectedIcon: const Icon(Icons.view_list)),
                  NavigationRailDestination(
                      icon: Icon(Icons.timer_outlined),
                      selectedIcon: Icon(Icons.timer),
                      label: Text(AppLocalizations.of(context)!.limits)),
                  NavigationRailDestination(
                      icon: const Icon(Icons.settings_outlined),
                      label: Text(AppLocalizations.of(context)!.settings),
                      selectedIcon: const Icon(Icons.settings)),
                ],
                selectedIndex: widget.navigationShell.currentIndex,
                onDestinationSelected: _selectScreen,
                extended: extendedNaviagtionRail,
                trailing: showRecordsUpdateDate
                    ? Text(
                        AppLocalizations.of(context)!.recordUpdated(
                            PreferencesService.isJuniorMode()
                                ? lastJuniorRecordUpdateDate
                                : lastRecordUpdateDate),
                        softWrap: true,
                      )
                    : showBaseTimeUpdateDate
                        ? Text(
                            AppLocalizations.of(context)!
                                .tablesUpdated(lastTableUpdateYear),
                          )
                        : SizedBox(),
                trailingAtBottom: true,
                minWidth: 96,
                labelType: extendedNaviagtionRail
                    ? NavigationRailLabelType.none
                    : NavigationRailLabelType.all,
                selectedLabelTextStyle: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyMedium!.color,
                ),
                backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
              ),
            Expanded(
              child: widget.navigationShell,
            )
          ],
        ));
  }
}
