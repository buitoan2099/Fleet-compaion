import 'dart:async';

import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/widgets/empty_state.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Bảng ĐK khi chưa kết nối (spec 04): EmptyState + nút mở màn 03.
class DisconnectedView extends StatelessWidget {
  const DisconnectedView({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return EmptyState(
      illustration: AppIllustrations.vehicleConnect,
      title: lang.vehicleNotConnected,
      description: lang.vehicleNotConnectedHint,
      action: FilledButton.icon(
        // push trả Future (kết quả khi màn đóng) – cố ý không chờ.
        onPressed: () => unawaited(context.push<void>(RoutePaths.connection)),
        icon: AppIcon(
          AppIcons.bluetooth,
          size: 20,
          color: context.appColors.onPrimary,
        ),
        label: Text(lang.vehicleConnect),
      ),
    );
  }
}
