import 'dart:async';

import 'package:fleet_companion/features/settings/bloc/settings_cubit.dart';
import 'package:fleet_companion/features/settings/widgets/app_switch.dart';
import 'package:fleet_companion/features/settings/widgets/settings_group.dart';
import 'package:fleet_companion/features/settings/widgets/settings_row.dart';
import 'package:fleet_companion/modules/auth/auth.dart';
import 'package:fleet_companion/shared/error/failure_message.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/tone.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/widgets/app_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Cài đặt › Bảo mật: công tắc đăng nhập bằng sinh trắc học. Đăng xuất là
/// nút riêng cuối màn (`LogoutButton`).
class SecuritySection extends StatelessWidget {
  const SecuritySection({super.key});

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    return BlocConsumer<SettingsCubit, SettingsState>(
      listenWhen: (prev, curr) =>
          curr.failure != null && prev.failure != curr.failure,
      listener: (context, state) => AppToast.show(
        context,
        title: state.failure!.message(context),
        tone: Tone.error,
      ),
      builder: (context, state) {
        final cubit = context.read<SettingsCubit>();
        final kind = state.biometricKind;
        // Máy không có sinh trắc học → nhóm không còn dòng nào → ẩn.
        if (kind == null) return const SizedBox.shrink();
        return SettingsGroup(
          title: lang.settingsSecurity,
          rows: [
            SettingsRow(
              icon: kind == BiometricKind.face
                  ? AppIcons.faceId
                  : AppIcons.fingerprint,
              label: lang.authSignInWith(
                kind == BiometricKind.face
                    ? lang.authBiometricFace
                    : lang.authBiometricFingerprint,
              ),
              subtitle: lang.authBiometricToggleHint,
              trailing: AppSwitch(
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
            ),
          ],
        );
      },
    );
  }
}
