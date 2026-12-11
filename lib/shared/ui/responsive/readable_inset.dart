import 'dart:math' as math;

import 'package:fleet_companion/shared/theme/app_dimens.dart';

/// Lề ngang để nội dung rộng tối đa [maxContentWidth] và nằm giữa.
///
/// Dùng làm padding của vùng cuộn thay cho bọc `ConstrainedBox` ngoài
/// `ListView` / `CustomScrollView`: vùng cuộn vẫn phủ cả màn nên kéo ở lề
/// (và kéo xuống làm mới) vẫn ăn trên tablet.
double readableInset(
  double availableWidth,
  double maxContentWidth, {
  double minInset = AppSpacing.screenH,
}) => math.max(minInset, (availableWidth - maxContentWidth) / 2);
