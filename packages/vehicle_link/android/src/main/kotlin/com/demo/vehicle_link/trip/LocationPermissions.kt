package com.demo.vehicle_link.trip

import android.Manifest
import android.app.Activity
import android.content.Context
import android.content.pm.PackageManager
import android.location.LocationManager
import android.os.Build
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import androidx.core.location.LocationManagerCompat
import com.demo.vehicle_link.LocationAccess
import com.demo.vehicle_link.LocationPermissionStatus

object LocationPermissions {
    const val REQUEST_CODE = 4201

    private fun granted(context: Context, permission: String) =
        ContextCompat.checkSelfPermission(context, permission) == PackageManager.PERMISSION_GRANTED

    /** Có FINE hoặc COARSE (đủ để chạy FGS type location). */
    fun hasForeground(context: Context) =
        granted(context, Manifest.permission.ACCESS_FINE_LOCATION) ||
            granted(context, Manifest.permission.ACCESS_COARSE_LOCATION)

    private fun hasBackground(context: Context) =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.Q ||
            granted(context, Manifest.permission.ACCESS_BACKGROUND_LOCATION)

    /**
     * Trạng thái hiện tại, KHÔNG đoán "từ chối vĩnh viễn": chưa có quyền → luôn [LocationAccess.DENIED].
     * `shouldShowRequestPermissionRationale` = false vừa có nghĩa "bị chặn", vừa có nghĩa
     * "vừa đổi trong Cài đặt" (vd sang "Luôn hỏi") → chỉ đọc trạng thái thì không phân biệt được.
     */
    fun status(context: Context): LocationPermissionStatus {
        val access = when {
            hasForeground(context) && hasBackground(context) -> LocationAccess.ALWAYS
            hasForeground(context) -> LocationAccess.WHEN_IN_USE
            else -> LocationAccess.DENIED
        }
        val lm = context.getSystemService(Context.LOCATION_SERVICE) as LocationManager
        return LocationPermissionStatus(
            access = access,
            precise = granted(context, Manifest.permission.ACCESS_FINE_LOCATION),
            serviceEnable = LocationManagerCompat.isLocationEnabled(lm),
        )
    }

    /**
     * Trạng thái ngay sau khi hỏi xong. Vẫn chưa có quyền mà hệ thống không cho giải thích
     * → hộp thoại đã bị chặn (từ chối 2 lần trên Android 11+) → chỉ còn mở Cài đặt.
     * Kết luận ở đây mới đúng: vừa hỏi thật, không phải đoán.
     */
    fun afterRequest(context: Context, activity: Activity?): LocationPermissionStatus {
        val current = status(context)
        if (current.access != LocationAccess.DENIED || activity == null) return current
        val blocked = !ActivityCompat.shouldShowRequestPermissionRationale(
            activity,
            Manifest.permission.ACCESS_FINE_LOCATION,
        )
        return if (blocked) current.copy(access = LocationAccess.DENIED_FOREVER) else current
    }

    /**
     * Quyền cần xin theo bước; null = không cần hỏi (đã có, hoặc Android < 10 không có quyền nền riêng).
     * Bước nền trên Android 11+: hệ thống không hiện hộp thoại mà mở trang quyền của app.
     */
    fun permissionsFor(context: Context, background: Boolean): Array<String>? = when {
        !background -> arrayOf(
            Manifest.permission.ACCESS_FINE_LOCATION,
            Manifest.permission.ACCESS_COARSE_LOCATION,
        )
        Build.VERSION.SDK_INT < Build.VERSION_CODES.Q || !hasForeground(context) -> null
        else -> arrayOf(Manifest.permission.ACCESS_BACKGROUND_LOCATION)
    }
}
