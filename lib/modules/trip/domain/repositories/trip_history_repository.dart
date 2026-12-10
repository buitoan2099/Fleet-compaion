import 'package:fleet_companion/core/result/result.dart';
import 'package:fleet_companion/modules/trip/domain/entities/track_point.dart';
import 'package:fleet_companion/modules/trip/domain/entities/trip_summary.dart';

/// Chuyến đã kết thúc – đọc cho màn lịch sử. Chuyến đang ghi / đang gián đoạn
/// (còn ghi tiếp được) không có ở đây – chúng ở `TripRepository`.
///
/// Đọc một lần (không theo dõi): màn tự đọc lại khi được mở / hiện lại.
abstract interface class TripHistoryRepository {
  /// Mới nhất trước, tối đa [limit] chuyến. [before] = giờ bắt đầu của chuyến
  /// cuối trang trước → trang sau (theo mốc, không theo offset: có chuyến mới
  /// kết thúc giữa hai lần đọc cũng không lặp / sót).
  Future<Result<List<TripSummary>>> listTrips({
    required int limit,
    DateTime? before,
  });

  /// Chuyến bắt đầu từ [from] trở đi (thẻ "Tuần này").
  Future<Result<List<TripSummary>>> tripsSince(DateTime from);

  /// `Ok(null)` khi không có (sai id / đã xoá).
  Future<Result<TripSummary?>> getTrip(String tripId);

  /// Mọi điểm của chuyến theo seq. Điểm trên máy bị dọn sau khi đồng bộ xong
  /// một thời gian → tải lại từ server (không lưu lại). Lỗi mạng: `Err`
  /// ([NoInternetFailure], [TimeoutFailure]…).
  Future<Result<List<TrackPoint>>> loadPoints(String tripId);
}
