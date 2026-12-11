import 'dart:async';

import 'package:fleet_companion/features/incident/bloc/upload_indicator_cubit.dart';
import 'package:fleet_companion/modules/evidence/evidence.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/navigation/route_paths.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/base/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Nút tròn nổi khi còn file bằng chứng đang tải / lỗi – đặt trong khung tab
/// (`app/router` ghép vào `AdaptiveScaffold`). Bấm → màn Ghi nhận sự cố của sự cố gần nhất.
class UploadIndicator extends StatelessWidget {
  const UploadIndicator({super.key});

  static const size = 52.0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UploadIndicatorCubit, UploadSummary>(
      builder: (context, summary) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: animation, child: child),
        ),
        child: summary.isVisible
            ? _Button(key: const ValueKey('upload'), summary: summary)
            : const SizedBox.shrink(key: ValueKey('none')),
      ),
    );
  }
}

class _Button extends StatelessWidget {
  const _Button({required this.summary, super.key});

  final UploadSummary summary;

  @override
  Widget build(BuildContext context) {
    final lang = context.lang;
    final colors = context.appColors;
    final hasError = summary.activeCount == 0 && summary.errorCount > 0;
    final color = hasError ? colors.error : colors.primary;
    final count = hasError ? summary.errorCount : summary.activeCount;
    final percent = (summary.progress * 100).floor();
    final incidentId = summary.latestIncidentId;
    return Semantics(
      button: true,
      label: hasError
          ? lang.uploadIndicatorErrors(count)
          : lang.uploadIndicatorActive(count, percent),
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: UploadIndicator.size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Positioned.fill: không có thì Material co theo nội dung (30 px).
            Positioned.fill(
              child: Material(
                color: colors.surface,
                shape: CircleBorder(side: BorderSide(color: colors.outline)),
                elevation: 3,
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: incidentId == null
                      ? null
                      : () => unawaited(
                          context.push(RoutePaths.incident(incidentId)),
                        ),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned.fill(
                          child: TweenAnimationBuilder<double>(
                            tween: Tween(end: hasError ? 1 : summary.progress),
                            duration: const Duration(milliseconds: 300),
                            builder: (context, v, _) =>
                                CircularProgressIndicator(
                                  value: v,
                                  strokeWidth: 3,
                                  color: color,
                                  backgroundColor: color.withValues(
                                    alpha: 0.15,
                                  ),
                                ),
                          ),
                        ),
                        if (hasError)
                          AppIcon(
                            AppIcons.alertTriangle,
                            size: 22,
                            color: color,
                          )
                        else
                          _RisingArrow(color: color),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (count >= 2)
              Positioned(
                top: -4,
                right: -4,
                child: Container(
                  constraints: const BoxConstraints(minWidth: 18),
                  height: 18,
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '$count',
                    style: context.textTheme.labelSmall?.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: colors.onPrimary,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Mũi tên trượt lên 6 px + mờ dần, lặp 1200 ms. Tắt khi người dùng giảm
/// chuyển động (`MediaQuery.disableAnimations`).
class _RisingArrow extends StatefulWidget {
  const _RisingArrow({required this.color});

  final Color color;

  @override
  State<_RisingArrow> createState() => _RisingArrowState();
}

class _RisingArrowState extends State<_RisingArrow>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller
        ..stop()
        ..value = 0;
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final icon = AppIcon(AppIcons.upload, size: 22, color: widget.color);
    return AnimatedBuilder(
      animation: _controller,
      child: icon,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_controller.value);
        return Opacity(
          opacity: 1 - t,
          child: Transform.translate(offset: Offset(0, -6 * t), child: child),
        );
      },
    );
  }
}
