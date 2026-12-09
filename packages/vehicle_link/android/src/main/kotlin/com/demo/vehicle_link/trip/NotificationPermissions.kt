package com.demo.vehicle_link.trip

import android.Manifest
import android.app.Activity
import android.content.Context
import android.os.Build
import androidx.core.app.ActivityCompat
import androidx.core.app.NotificationManagerCompat
import com.demo.vehicle_link.NotificationAccess

/**
 * Quyền hiện thông báo. Thiếu quyền thì foreground service ghi chuyến vẫn chạy nhưng thông báo
 * "Đang ghi" bị ẩn (người dùng không thấy app đang dùng vị trí, không có nút Dừng).
 *
 * Android 13+ là quyền runtime `POST_NOTIFICATIONS`; trước 13 chỉ có công tắc trong Cài đặt
 * (không có hộp thoại) → tắt = chỉ còn mở Cài đặt.
 */
object NotificationPermissions {
    const val REQUEST_CODE = 4202

    private fun enabled(context: Context) = NotificationManagerCompat.from(context).areNotificationsEnabled()

    /** Có hộp thoại runtime để hỏi không (Android 13+). */
    fun canAsk() = Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU

    /** Giống quyền vị trí: chỉ đọc trạng thái thì KHÔNG đoán "bị chặn" (xem [afterRequest]). */
    fun status(context: Context): NotificationAccess = when {
        enabled(context) -> NotificationAccess.GRANTED
        canAsk() -> NotificationAccess.DENIED
        else -> NotificationAccess.DENIED_FOREVER
    }

    /** Ngay sau khi hỏi: vẫn chưa có mà hệ thống không cho giải thích → hộp thoại đã bị chặn. */
    fun afterRequest(context: Context, activity: Activity?): NotificationAccess {
        val current = status(context)
        if (current != NotificationAccess.DENIED || activity == null || !canAsk()) return current
        val blocked = !ActivityCompat.shouldShowRequestPermissionRationale(
            activity,
            Manifest.permission.POST_NOTIFICATIONS,
        )
        return if (blocked) NotificationAccess.DENIED_FOREVER else current
    }

    /** Quyền cần xin; null = không có gì để hỏi (đã có, hoặc Android < 13). */
    fun permissionsToRequest(context: Context): Array<String>? =
        if (canAsk() && !enabled(context)) arrayOf(Manifest.permission.POST_NOTIFICATIONS) else null
}
