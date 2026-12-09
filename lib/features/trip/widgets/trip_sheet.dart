import 'package:fleet_companion/features/trip/bloc/trip_cubit.dart';
import 'package:fleet_companion/features/trip/widgets/inline_stat.dart';
import 'package:fleet_companion/features/trip/widgets/interrupt_reason_text.dart';
import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

/// Tấm cố định đáy màn đang ghi: 3 chỉ số + nút Kết thúc.
///
/// "Báo sự cố" (spec) chưa có – chờ màn 12.
class TripSheet extends StatelessWidget {
  const TripSheet({required this.onEnd, super.key});

  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    final text = context.textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final integer = NumberFormat.decimalPattern(locale);
    final oneDecimal = NumberFormat.decimalPattern(locale)
      ..minimumFractionDigits = 1
      ..maximumFractionDigits = 1;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(top: BorderSide(color: colors.outline)),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppRadius.xl),
        ),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: AppSpacing.lg),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.md,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.outline,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              BlocSelector<TripCubit, TripScreenState, TripInterrupted?>(
                selector: (s) => s.status is TripInterrupted
                    ? s.status! as TripInterrupted
                    : null,
                builder: (context, interrupted) => interrupted == null
                    ? const SizedBox.shrink()
                    : Text(
                        interruptReasonText(lang, interrupted.reason),
                        style: text.bodyMedium?.copyWith(color: colors.error),
                      ),
              ),
              // Selector trả chữ hiển thị → chỉ rebuild khi số đổi.
              BlocSelector<
                TripCubit,
                TripScreenState,
                (String, String, String)
              >(
                selector: (s) => (
                  s.metrics.currentSpeedKmh == null
                      ? '–'
                      : integer.format(s.metrics.currentSpeedKmh!.round()),
                  oneDecimal.format(s.metrics.distanceKm),
                  s.metrics.avgSpeedKmh == null
                      ? '–'
                      : integer.format(s.metrics.avgSpeedKmh!.round()),
                ),
                builder: (context, v) => Row(
                  spacing: AppSpacing.md,
                  children: [
                    Expanded(
                      child: InlineStat(
                        label: lang.speed,
                        value: v.$1,
                        unit: lang.unitKmh,
                      ),
                    ),
                    Expanded(
                      child: InlineStat(
                        label: lang.distance,
                        value: v.$2,
                        unit: lang.unitKm,
                      ),
                    ),
                    Expanded(
                      child: InlineStat(
                        label: lang.tripAverage,
                        value: v.$3,
                        unit: lang.unitKmh,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: colors.error,
                  foregroundColor: colors.onPrimary,
                ),
                onPressed: onEnd,
                icon: AppIcon(AppIcons.stop, size: 20, color: colors.onPrimary),
                label: Text(lang.endTrip),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
