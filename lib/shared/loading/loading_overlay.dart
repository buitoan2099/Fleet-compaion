import 'dart:async';

import 'package:fleet_companion/shared/extensions/lang_extension.dart';
import 'package:fleet_companion/shared/loading/bloc/loading_cubit.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/theme/app_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Hiển thị loading toàn app theo [LoadingCubit]. Gắn **một lần** ở
/// `MaterialApp.router(builder:)` → nằm trên Navigator (phủ cả dialog), sống
/// qua mọi lần chuyển màn.
///
/// Giao diện: nền `background` 72% (nhạt), giữa màn thẻ có logo + spinner.
/// Đang tải → chặn chạm toàn app và hiện lớp phủ **ngay** (bấm là thấy phản
/// hồi). [delay] > 0 → chỉ hiện sau khoảng đó (tránh nháy khi API nhanh), vẫn
/// chặn chạm ngay.
class LoadingOverlay extends StatefulWidget {
  const LoadingOverlay({
    required this.child,
    this.delay = Duration.zero,
    super.key,
  });

  final Widget child;
  final Duration delay;

  @override
  State<LoadingOverlay> createState() => _LoadingOverlayState();
}

class _LoadingOverlayState extends State<LoadingOverlay> {
  /// Đã qua [LoadingOverlay.delay] → hiện lớp phủ.
  bool _visible = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Listener của BlocConsumer không chạy cho state ban đầu → cubit đã bật
    // trước khi overlay gắn vào cây thì tự bắt đầu ở đây.
    if (context.read<LoadingCubit>().state) _start();
  }

  /// Hiện ngay nếu không có delay, không thì hẹn giờ.
  void _start() {
    if (widget.delay == Duration.zero) {
      _visible = true;
      return;
    }
    _timer = Timer(widget.delay, () {
      if (mounted) setState(() => _visible = true);
    });
  }

  void _onLoading(BuildContext context, bool loading) {
    _timer?.cancel();
    _timer = null;
    if (loading) {
      setState(_start);
    } else if (_visible) {
      setState(() => _visible = false);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoadingCubit, bool>(
      listener: _onLoading,
      builder: (context, loading) => Stack(
        children: [
          // Đang tải → cả app không nhận chạm (kể cả trong lúc chờ delay →
          // không bấm 2 lần được).
          AbsorbPointer(absorbing: loading, child: widget.child),
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: _visible ? const _Barrier() : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Barrier extends StatelessWidget {
  const _Barrier();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black.withValues(alpha: 0.1),
      child: Center(
        child: Semantics(
          liveRegion: true,
          label: context.lang.commonLoading,
          child: const _LoadingCard(),
        ),
      ),
    );
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  static const _card = 82.0;
  static const _logo = 25.0;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      width: _card,
      height: _card,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        boxShadow: [
          BoxShadow(
            color: colors.text.withValues(alpha: 0.12),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: CupertinoActivityIndicator(radius: _logo, color: colors.primary),
      ),
    );
  }
}
