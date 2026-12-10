import 'package:fleet_companion/shared/extensions/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

/// Bản đồ OSM dùng chung: lộ trình, điểm bắt đầu, vị trí hiện tại.
///
/// Nhận [LatLng] (không nhận entity của module) để `shared/` không phụ thuộc
/// `modules/`. Feature đổi điểm của mình sang [LatLng].
class BaseMap extends StatelessWidget {
  const BaseMap({
    required this.controller,
    required this.initialCenter,
    this.initialZoom = 16,
    this.route = const [],
    this.start,
    this.end,
    this.current,
    this.event,
    this.eventColor,
    this.fitRoute = false,
    this.onPositionChanged,
    this.onMapReady,
    this.tileProvider,
    super.key,
  });

  final MapController controller;
  final LatLng initialCenter;
  final double initialZoom;
  final List<LatLng> route;
  final LatLng? start;

  /// Điểm kết thúc (màn chi tiết chuyến) – chấm màu error.
  final LatLng? end;
  final LatLng? current;

  /// Điểm sự kiện (màn chi tiết cảnh báo): chấm 8 + vòng 22 màu [eventColor]
  /// (mặc định `warning`).
  final LatLng? event;
  final Color? eventColor;

  /// Mở bản đồ đã thu / phóng vừa cả [route] (bỏ qua [initialCenter] /
  /// [initialZoom] khi có ≥ 2 điểm).
  final bool fitRoute;

  /// `hasGesture` = true khi người dùng kéo / phóng bản đồ (không phải code move).
  final PositionCallback? onPositionChanged;

  /// Bản đồ đã dựng xong – từ lúc này mới gọi được `controller.move`.
  final VoidCallback? onMapReady;

  /// Mặc định tải ảnh nền qua mạng; test truyền provider không gọi mạng.
  final TileProvider? tileProvider;

  /// Mức phóng nhỏ nhất cho phép thu bản đồ.
  static const minZoom = 3.0;

  /// OSM yêu cầu định danh app trong User-Agent (chính sách dùng tile).
  static const _userAgentPackage = 'com.example.fleet_companion';

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return FlutterMap(
      mapController: controller,
      options: MapOptions(
        initialCenter: initialCenter,
        initialZoom: initialZoom,
        initialCameraFit: fitRoute && route.length >= 2
            ? CameraFit.coordinates(
                coordinates: route,
                padding: const EdgeInsets.all(28),
                maxZoom: 17,
              )
            : null,
        // Nhỏ hơn ~3 thì cả thế giới hẹp hơn màn hình → flutter_map vẽ lặp
        // lộ trình / điểm ở mỗi bản sao thế giới, trông như nhiều xe.
        minZoom: minZoom,
        onPositionChanged: onPositionChanged,
        onMapReady: onMapReady,
        interactionOptions: const InteractionOptions(
          // Xoay bản đồ dễ chạm nhầm khi lái, không cần cho bản đầu.
          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
        ),
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: _userAgentPackage,
          tileProvider: tileProvider,
        ),
        if (route.length >= 2)
          PolylineLayer(
            polylines: [
              Polyline(points: route, strokeWidth: 6, color: colors.primary),
            ],
          ),
        CircleLayer(
          circles: [
            if (start case final start?)
              CircleMarker(
                point: start,
                radius: 8,
                color: colors.success,
                borderColor: colors.background,
                borderStrokeWidth: 3,
              ),
            if (end case final end?)
              CircleMarker(
                point: end,
                radius: 8,
                color: colors.error,
                borderColor: colors.background,
                borderStrokeWidth: 3,
              ),
            if (event case final event?) ...[
              CircleMarker(
                point: event,
                radius: 22,
                color: (eventColor ?? colors.warning).withValues(alpha: 0.25),
              ),
              CircleMarker(
                point: event,
                radius: 8,
                color: eventColor ?? colors.warning,
                borderColor: colors.background,
                borderStrokeWidth: 3,
              ),
            ],
            if (current case final current?) ...[
              CircleMarker(
                point: current,
                radius: 22,
                color: colors.primary.withValues(alpha: 0.25),
              ),
              CircleMarker(
                point: current,
                radius: 10,
                color: colors.primary,
                borderColor: colors.onPrimary,
                borderStrokeWidth: 3,
              ),
            ],
          ],
        ),
        // Chưa có url_launcher → chỉ hiện chữ, chưa mở trang bản quyền.
        SimpleAttributionLayer.singleLink(
          text: '© OpenStreetMap contributors',
          backgroundColor: colors.surface,
          foregroundColor: colors.textMuted,
        ),
      ],
    );
  }
}
