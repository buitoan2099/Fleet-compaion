import 'package:fleet_companion/features/settings/widgets/app_section.dart';
import 'package:fleet_companion/features/settings/widgets/logout_button.dart';
import 'package:fleet_companion/features/settings/widgets/security_section.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:flutter/material.dart';

/// Màn Cài đặt. Hiện có: Ứng dụng (nguồn xe, ngôn ngữ, giao diện) và
/// Bảo mật. Nhóm Đồng bộ / Geofence / Bằng chứng / Thông báo thêm khi có
/// tính năng tương ứng.
class SettingsPage extends StatelessWidget {
  const SettingsPage({required this.version, super.key});

  /// Đã định dạng sẵn, vd "1.0.0 (dev)" – app/ cấp (PackageInfo + flavor).
  final String version;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.lang.navSettings)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenH),
        children: [
          AppSection(version: version),
          const SizedBox(height: AppSpacing.lg),
          const SecuritySection(),
          // Nút riêng cuối màn, tách khỏi các nhóm cài đặt.
          const SizedBox(height: AppSpacing.xxl),
          const LogoutButton(),
        ],
      ),
    );
  }
}
