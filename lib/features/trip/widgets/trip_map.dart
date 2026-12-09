import 'package:fleet_companion/modules/trip/trip.dart';
import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:fleet_companion/shared/theme/app_dimens.dart';
import 'package:fleet_companion/shared/ui/base/app_assets.dart';
import 'package:fleet_companion/shared/ui/map/base_map.dart';
import 'package:fleet_companion/shared/ui/widgets/icon_square_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

/// Bản đồ toàn màn của chuyến đang ghi: tự theo xe; người dùng kéo bản đồ →
/// ngừng theo, nút "Về vị trí của tôi" nổi bật (viền primary) để theo lại.
///
/// [topLeading] (chip trạng thái) nằm cùng hàng với nút, trên bản đồ.
class TripMap extends StatefulWidget {
  const TripMap({
    required this.points,
    required this.topLeading,
    this.tileProvider,
    super.key,
  });

  final List<TrackPoint> points;
  final Widget topLeading;

  /// Chỉ test truyền (không tải ảnh nền qua mạng).
  final TileProvider? tileProvider;

  /// Chưa có điểm nào: tạm đặt ở trung tâm TP.HCM, đợi GPS.
  static const _fallback = LatLng(10.7769, 106.7009);

  @override
  State<TripMap> createState() => _TripMapState();
}

class _TripMapState extends State<TripMap> {
  final _controller = MapController();
  var _following = true;

  /// Bản đồ đã dựng xong → mới gọi `move` được.
  var _ready = false;

  @override
  void didUpdateWidget(TripMap old) {
    super.didUpdateWidget(old);
    final last = widget.points.lastOrNull;
    if (_following && _ready && last != null && last != old.points.lastOrNull) {
      _controller.move(LatLng(last.lat, last.lng), _controller.camera.zoom);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _recenter() {
    setState(() => _following = true);
    if (widget.points.lastOrNull case final last?) {
      _controller.move(LatLng(last.lat, last.lng), _controller.camera.zoom);
    }
  }

  @override
  Widget build(BuildContext context) {
    final route = [for (final p in widget.points) LatLng(p.lat, p.lng)];
    final colors = context.appColors;
    return Stack(
      children: [
        Positioned.fill(
          child: BaseMap(
            controller: _controller,
            initialCenter: route.lastOrNull ?? TripMap._fallback,
            route: route,
            start: route.firstOrNull,
            current: route.lastOrNull,
            tileProvider: widget.tileProvider,
            onPositionChanged: (camera, hasGesture) {
              _ready = true;
              if (hasGesture && _following) setState(() => _following = false);
            },
          ),
        ),
        Positioned(
          top: MediaQuery.paddingOf(context).top + AppSpacing.md,
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: widget.topLeading,
                ),
              ),
              DecoratedBox(
                // Không theo xe → viền primary để người dùng thấy nút.
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  border: _following
                      ? null
                      : Border.all(color: colors.primary, width: 2),
                ),
                child: IconSquareButton(
                  icon: AppIcons.navigation,
                  tooltip: context.lang.tripMyLocation,
                  onPressed: _recenter,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
