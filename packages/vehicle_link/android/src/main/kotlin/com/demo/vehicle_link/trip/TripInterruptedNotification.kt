package com.demo.vehicle_link.trip

import android.annotation.SuppressLint
import android.app.PendingIntent
import android.content.Context
import androidx.core.app.NotificationChannelCompat
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import com.demo.vehicle_link.R

/**
 * Thông báo "Chuyến đi bị gián đoạn". Khi service dừng, thông báo "Đang ghi" biến mất
 * theo → tài xế đang lái không biết đã ngừng ghi. Gửi từ native vì lúc gián đoạn thường
 * không có Flutter engine (vd thu hồi quyền vị trí → hệ thống kill process → service tự
 * khởi động lại và phát hiện mất quyền).
 *
 * Kênh riêng mức HIGH (có âm thanh) – khác kênh "Đang ghi" (LOW, im lặng).
 */
object TripInterruptedNotification {
    private const val CHANNEL_ID = "trip_interrupted"
    private const val NOTIFICATION_ID = 1043

    /** Thiếu quyền thông báo / chữ trống (chuyến bắt đầu từ bản cũ) → bỏ qua. */
    @SuppressLint("MissingPermission") // đã kiểm areNotificationsEnabled
    fun show(context: Context, title: String, text: String) {
        val manager = NotificationManagerCompat.from(context)
        if (title.isEmpty() || !manager.areNotificationsEnabled()) return
        manager.createNotificationChannel(
            NotificationChannelCompat.Builder(CHANNEL_ID, NotificationManagerCompat.IMPORTANCE_HIGH)
                .setName(title)
                .build(),
        )
        val open = context.packageManager.getLaunchIntentForPackage(context.packageName)?.let {
            PendingIntent.getActivity(context, 0, it, PendingIntent.FLAG_IMMUTABLE)
        }
        val notification = NotificationCompat.Builder(context, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_trip_notification)
            .setContentTitle(title)
            .setContentText(text)
            .setStyle(NotificationCompat.BigTextStyle().bigText(text))
            .setPriority(NotificationCompat.PRIORITY_HIGH) // Android < 8 (không có kênh)
            .setCategory(NotificationCompat.CATEGORY_STATUS)
            .setContentIntent(open)
            .setAutoCancel(true)
            .build()
        manager.notify(NOTIFICATION_ID, notification)
    }

    /** Bắt đầu chuyến mới / kết thúc → thông báo cũ không còn đúng. */
    fun cancel(context: Context) {
        NotificationManagerCompat.from(context).cancel(NOTIFICATION_ID)
    }
}
