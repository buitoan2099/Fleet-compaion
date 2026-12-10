import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rxdart/rxdart.dart';

/// Transformer cho `on<Event>(…, transformer: …)` – dựng từ toán tử RxDart.
/// Mỗi transformer chỉ áp cho loại event của handler đó; các handler khác của
/// cùng Bloc chạy độc lập.
///
/// Mặc định của Bloc (không truyền transformer) là chạy song song mọi event.

/// Xếp hàng, chạy lần lượt (vd lệnh gửi xe phải đúng thứ tự).
EventTransformer<E> sequential<E>() =>
    (events, mapper) => events.asyncExpand(mapper);

/// Event mới → huỷ việc đang chạy, chỉ lấy kết quả lần cuối (`switchMap`).
/// Vd đọc lại khi đổi tab nhanh, đổi bộ lọc liên tục.
EventTransformer<E> restartable<E>() =>
    (events, mapper) => events.switchMap(mapper);

/// Đang bận thì bỏ event mới (`exhaustMap`). Handler phải `await` tới khi
/// việc xong thì mới chặn được. Vd tải thêm trang, nút gửi bấm liên tục.
EventTransformer<E> droppable<E>() =>
    (events, mapper) => events.exhaustMap(mapper);

/// Chờ ngừng gửi [duration] rồi mới chạy, và huỷ lần chạy cũ nếu chưa xong.
/// Vd ô tìm kiếm gọi theo từng phím: gõ "ha noi" chỉ tìm một lần.
EventTransformer<E> debounceRestartable<E>(Duration duration) =>
    (events, mapper) => events.debounceTime(duration).switchMap(mapper);

/// Chạy event đầu, bỏ các event tới trong [duration] sau đó (vd cập nhật UI
/// tối đa 1 lần / giây từ nguồn 5 Hz).
EventTransformer<E> throttle<E>(Duration duration) =>
    (events, mapper) => events
        .throttleTime(duration, trailing: true, leading: true)
        .flatMap(mapper);
