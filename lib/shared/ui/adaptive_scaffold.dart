import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/responsive/responsive_builder.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdaptiveScaffold extends StatelessWidget {
  const AdaptiveScaffold({required this.shell, this.overlay, super.key});

  final StatefulNavigationShell shell;

  /// Nút nổi góc dưới trái vùng nội dung, trên mọi tab (vd nút đang tải bằng
  /// chứng). `app/` ghép vào – khung không biết feature nào.
  final Widget? overlay;

  /// Đặt [overlay] cách mép trái 16, cách đáy vùng nội dung 16 (= trên thanh
  /// điều hướng 16 ở màn hẹp).
  Widget _content() {
    final overlay = this.overlay;
    if (overlay == null) return shell;
    return Stack(
      children: [
        shell,
        Positioned(
          left: 16,
          bottom: 16,
          child: SafeArea(top: false, right: false, child: overlay),
        ),
      ],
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
              for (final (icon, label) in tabs)
                NavigationDestination(icon: AppIcon(icon), label: label),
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
                for (final (icon, label) in tabs)
                  NavigationRailDestination(
                    icon: AppIcon(icon),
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
