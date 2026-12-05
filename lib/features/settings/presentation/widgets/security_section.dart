import 'dart:async';

import 'package:fleet_companion/features/settings/presentation/bloc/security_cubit.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:fleet_companion/shared/ui/widgets/section_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cài đặt › Bảo mật: công tắc đăng nhập bằng sinh trắc học + Đăng xuất.
/// Bản tạm (màn 09 theo design để sau).
class SecuritySection extends StatelessWidget {
  const SecuritySection({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    return BlocConsumer<SecurityCubit, SecurityState>(
      listenWhen: (prev, curr) =>
          curr.failure != null && prev.failure != curr.failure,
      listener: (context, state) => ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(state.failure!.message(context))),
        ),
      builder: (context, state) {
        final cubit = context.read<SecurityCubit>();
        final kind = state.biometricKind;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionTitle(lang.settingsSecurity),
            if (kind != null)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary: AppIcon(
                  kind == BiometricKind.face
                      ? AppIcons.faceId
                      : AppIcons.fingerprint,
                  size: 20,
                  color: colors.text,
                ),
                title: Text(
                  lang.authSignInWith(
                    kind == BiometricKind.face
                        ? lang.authBiometricFace
                        : lang.authBiometricFingerprint,
                  ),
                ),
                subtitle: Text(lang.authBiometricToggleHint),
                value: state.biometricEnabled,
                onChanged: state.busy
                    ? null
                    : (value) => unawaited(
                        cubit.setBiometric(
                          enabled: value,
                          reason: lang.authBiometricEnableReason,
                        ),
                      ),
              ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: AppIcon(AppIcons.logout, size: 20, color: colors.error),
              title: Text(
                lang.authSignOut,
                style: TextStyle(color: colors.error),
              ),
              onTap: () => unawaited(_confirmLogout(context, cubit)),
            ),
          ],
        );
      },
    );
  }

  static Future<void> _confirmLogout(
    BuildContext context,
    SecurityCubit cubit,
  ) async {
    final lang = context.lang;
    final colors = context.appColors;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(lang.authSignOutConfirm),
        content: Text(lang.authSignOutBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(lang.commonCancel),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: colors.error),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(lang.authSignOut),
          ),
        ],
      ),
    );
    if (confirmed ?? false) await cubit.logout();
  }
}
