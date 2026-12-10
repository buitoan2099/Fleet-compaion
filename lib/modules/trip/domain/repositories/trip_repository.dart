import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/trip/domain/entities/track_point.dart';
import 'package:fleet_companion/modules/trip/domain/entities/trip_settings.dart';
import 'package:fleet_companion/modules/trip/domain/entities/trip_status.dart';

/// Ghi chuyến đi. Native ghi điểm vào journal trên đĩa (sống khi app nền / bị
/// vuốt tắt trên Android); repository giữ trạng thái chuyến cho cả app.
abstract interface class TripRepository {
  /// Trạng thái hiện tại; `null` = không có chuyến.
  TripStatus? get current;

  /// Phát **ngay** trạng thái hiện tại khi nghe, sau đó mọi thay đổi.
  Stream<TripStatus?> watchStatus();

  /// Hỏi lại native (mở app, quay lại từ nền) – chuyến có thể đã bị gián đoạn.
  Future<Result<TripStatus?>> refresh();

  /// `true` **một lần** sau khi người dùng bấm thông báo chuyến đi để mở app
  /// (Android; iOS luôn `false`). Gọi khi mở app và mỗi lần quay lại từ nền.
  Future<Result<bool>> consumeOpenRequest();

  /// Trả id chuyến. Lỗi: [PermissionFailure], [LocationServiceOffFailure],
  /// [TripActiveFailure], [NativeFailure].
  Future<Result<String>> start(TripSettings settings);

  /// Ghi tiếp chuyến đang gián đoạn: cùng id, điểm mới nối tiếp seq cũ.
  /// Lỗi: [PermissionFailure], [LocationServiceOffFailure], [TripActiveFailure]
  /// (đang ghi rồi), [NativeFailure] (không có chuyến, không khởi động được).
  Future<Result<Unit>> resume(TripSettings settings);

  /// Kết thúc chuyến đang ghi hoặc đang gián đoạn. Journal vẫn giữ.
  Future<Result<Unit>> stop();

  /// Điểm live – có thể rơi, chỉ để vẽ. Cần đủ → [watchTrack] / [readPoints].
  Stream<TrackPoint> watchPoints();

  /// Đọc từ journal: seq > [afterSeq], tối đa [limit] điểm, theo thứ tự seq.
  Future<Result<List<TrackPoint>>> readPoints(
    String tripId, {
    int afterSeq = 0,
    int limit = 1000,
  });

  /// Toàn bộ lộ trình, **đủ và không trùng**: đọc journal, rồi nối điểm live;
  /// thấy hở seq (rơi mẫu) → đọc bù. Mỗi lần đổi phát cả danh sách.
  /// Đọc journal lỗi → `addError(Failure)`, lần điểm sau thử lại.
  Stream<List<TrackPoint>> watchTrack(String tripId);
}
