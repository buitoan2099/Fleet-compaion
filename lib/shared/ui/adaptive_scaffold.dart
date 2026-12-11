import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/responsive/responsive_builder.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Badge số trên một tab (vd số cảnh báo chưa đọc).
class TabBadge {
  const TabBadge({required this.count, required this.semanticLabel});

  final int count;

  /// Trình đọc màn hình đọc thay cho con số ("2 cảnh báo chưa đọc").
  final String semanticLabel;
}

class AdaptiveScaffold extends StatelessWidget {
  const AdaptiveScaffold({
    required this.shell,
    this.overlay,
    this.badges = const {},
    super.key,
  });

  final StatefulNavigationShell shell;

  /// Chỉ số tab → badge. `app/` ghép vào (khung không biết feature nào).
  final Map<int, TabBadge> badges;

  /// Nút nổi góc dưới phải vùng nội dung, trên mọi tab (vd nút đang tải bằng
  /// chứng). `app/` ghép vào – khung không biết feature nào.
  final Widget? overlay;

  /// Đặt [overlay] cách mép phải 16, cách đáy vùng nội dung 16 (= trên thanh
  /// điều hướng 16 ở màn hẹp).
  Widget _content() {
    final overlay = this.overlay;
    if (overlay == null) return shell;
    return Stack(
      children: [
        shell,
        Positioned(
          right: 16,
          bottom: 16,
          child: SafeArea(top: false, left: false, child: overlay),
        ),
      ],
    );
  }

  /// Icon tab, kèm badge nếu có: > 9 hiện "9+", 0 thì ẩn.
  Widget _icon(int index, String icon) {
    final badge = badges[index];
    if (badge == null || badge.count <= 0) return AppIcon(icon);
    return Semantics(
      label: badge.semanticLabel,
      child: Badge(
        label: ExcludeSemantics(
          child: Text(badge.count > 9 ? '9+' : '${badge.count}'),
        ),
        child: AppIcon(icon),
      ),
    );
  }

  void _onSelectTab(int index) =>
      shell.goBranch(index, initialLocation: index == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final tabs = <(String, String)>[
      (AppIcons.gauge, lang.navDashboard),
      (AppIcons.route, lang.navTrips),
      (AppIcons.bell, lang.navAlerts),
      (AppIcons.clock, lang.navHistory),
      (AppIcons.settings, lang.navSettings),
    ];
    return ResponsiveBuilder(
      compact: (context) {
        return Scaffold(
          body: _content(),
          bottomNavigationBar: NavigationBar(
            selectedIndex: shell.currentIndex,
            onDestinationSelected: _onSelectTab,
            destinations: [
              for (final (i, (icon, label)) in tabs.indexed)
                NavigationDestination(icon: _icon(i, icon), label: label),
            ],
          ),
        );
      },
      medium: (context) => _withRail(tabs, extended: false),
      expanded: (context) => _withRail(tabs, extended: true),
    );
  }

  Widget _withRail(List<(String, String)> tabs, {required bool extended}) {
    return Scaffold(
      body: Row(
        children: [
          SafeArea(
            right: false,
            child: NavigationRail(
              extended: extended,
              // Rail rộng đã hiện chữ cạnh icon -> bắt buộc none, nếu không sẽ lỗi assert
              labelType: extended
                  ? NavigationRailLabelType.none
                  : NavigationRailLabelType.all,
              destinations: [
                for (final (i, (icon, label)) in tabs.indexed)
                  NavigationRailDestination(
                    icon: _icon(i, icon),
                    label: Text(label),
                  ),
              ],
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _onSelectTab,
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: _content()),
        ],
      ),
    );
  }
}
