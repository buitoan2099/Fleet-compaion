import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:flutter/material.dart';

/// Chỗ giữ danh sách khi đọc lần đầu (sliver): [count] khối `surfaceHigh`
/// cao [itemHeight], bo `AppRadius.md`, cách 10, nhấp nháy opacity.
///
/// Cả khối cùng nhấp nháy một nhịp (một `AnimationController`) thay vì mỗi
/// dòng một controller. Máy bật giảm chuyển động → đứng yên.
class SkeletonList extends StatefulWidget {
  const SkeletonList({this.count = 3, this.itemHeight = 72, super.key});

  final int count;
  final double itemHeight;

  @override
  State<SkeletonList> createState() => _SkeletonListState();
}

class _SkeletonListState extends State<SkeletonList>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    lowerBound: 0.45,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller
        ..stop()
        ..value = 1;
    } else if (!_controller.isAnimating) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final block = DecoratedBox(
      decoration: BoxDecoration(
        color: context.appColors.surfaceHigh,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: SizedBox(height: widget.itemHeight, width: double.infinity),
    );
    return SliverFadeTransition(
      opacity: _controller,
      sliver: SliverList.separated(
        itemCount: widget.count,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (_, _) => block,
      ),
    );
  }
}
