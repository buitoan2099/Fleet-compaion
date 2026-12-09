import 'package:fleet_companion/features/onboarding/bloc/location_permission_state.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/widgets/list_item_card.dart';
import 'package:fleet_companion/shared/ui/widgets/tone_avatar.dart';
import 'package:flutter/material.dart';

/// Một bước xin quyền: icon + màu + mô tả theo [status].
class PermissionStepTile extends StatelessWidget {
  const PermissionStepTile({
    required this.title,
    required this.hint,
    required this.icon,
    required this.status,
    super.key,
  });

  final String title;

  /// Mô tả khi bước chưa xong / chưa bị từ chối.
  final String hint;

  /// Icon khi chưa xong (`AppIcons`).
  final String icon;
  final PermissionStepStatus status;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final (avatarIcon, tone, subtitle) = switch (status) {
      PermissionStepStatus.done => (
        AppIcons.check,
        Tone.success,
        lang.permissionAllowed,
      ),
      PermissionStepStatus.current => (icon, Tone.primary, hint),
      PermissionStepStatus.pending => (icon, Tone.neutral, hint),
      PermissionStepStatus.denied => (
        AppIcons.alertTriangle,
        Tone.error,
        lang.permissionDenied,
      ),
    };
    return ListItemCard(
      title: title,
      subtitle: subtitle,
      leading: ToneAvatar(icon: avatarIcon, tone: tone),
      highlighted: status == PermissionStepStatus.current,
    );
  }
}
