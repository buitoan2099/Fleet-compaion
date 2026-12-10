package com.demo.vehicle_link.trip

import android.app.PendingIntent
import android.content.Context
import android.content.Intent

/**
 * Intent khi bấm thông báo chuyến đi (đang ghi / gián đoạn): mở Activity chính
 * với action riêng để plugin biết phải đưa người dùng tới màn chuyến đi.
 *
 * Không dùng thẳng `getLaunchIntentForPackage`: intent đó trùng intent gốc của
 * task (MAIN + LAUNCHER) → app đang chạy chỉ được đưa lên trước, Activity
 * **không** nhận `onNewIntent` → plugin không biết người dùng bấm thông báo.
 * Action riêng + SINGLE_TOP | CLEAR_TOP (MainActivity `singleTop`) → app đang
 * chạy nhận `onNewIntent`; app đã chết → Activity mới tạo với intent này.
 */
internal object TripOpenIntent {
    const val ACTION_OPEN_TRIP = "com.demo.vehicle_link.action.OPEN_TRIP"

    fun pending(context: Context, requestCode: Int): PendingIntent? {
        val component = context.packageManager
            .getLaunchIntentForPackage(context.packageName)?.component ?: return null
        val intent = Intent(ACTION_OPEN_TRIP)
            .setComponent(component)
            .addFlags(
                Intent.FLAG_ACTIVITY_NEW_TASK or
                    Intent.FLAG_ACTIVITY_SINGLE_TOP or
                    Intent.FLAG_ACTIVITY_CLEAR_TOP,
            )
        return PendingIntent.getActivity(
            context,
            requestCode,
            intent,
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
    }

    /**
     * Mở từ "Gần đây" sau khi process bị huỷ: hệ thống gửi lại intent cũ kèm
     * LAUNCHED_FROM_HISTORY – không phải người dùng vừa bấm thông báo.
     */
    fun isOpenTrip(intent: Intent?): Boolean =
        intent?.action == ACTION_OPEN_TRIP &&
            intent.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY == 0
}
