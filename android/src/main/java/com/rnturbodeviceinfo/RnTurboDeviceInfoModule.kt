package com.rnturbodeviceinfo

import android.os.Build
import com.facebook.react.bridge.ReactApplicationContext
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager
import android.app.ActivityManager

class RnTurboDeviceInfoModule(reactContext: ReactApplicationContext) :
  NativeRnTurboDeviceInfoSpec(reactContext) {

    override fun getName() = NAME


    override fun getDeviceBrand(): String {
        return Build.BRAND
    }

    override fun getDevice(): String {
        return Build.DEVICE
    }

    override fun getDeviceModel(): String {
        return Build.MODEL
    }

    override fun getDeviceManufacturer(): String {
        return Build.MANUFACTURER
    }

    override fun getProduct(): String {
        return Build.PRODUCT
    }


    override fun getHardware(): String {
        return Build.HARDWARE
    }

    override fun getOsName(): String {
        return "Android"
    }

    override fun getOsVersion(): String {
        return Build.VERSION.RELEASE
    }

    override fun getReadableVersion(): String {
        val packageInfo = reactApplicationContext.packageManager
            .getPackageInfo(reactApplicationContext.packageName, 0)
        return "${packageInfo.versionName} (build ${packageInfo.longVersionCode})"
    }





override fun getBatteryPercentage(): Double? {
    val batteryManager = reactApplicationContext
        .getSystemService(Context.BATTERY_SERVICE) as BatteryManager
    val level = batteryManager.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)
    return level.toDouble()
}

override fun getIsBatteryCharging(): Boolean {
    val batteryManager = reactApplicationContext
        .getSystemService(Context.BATTERY_SERVICE) as BatteryManager
    val status = batteryManager.getIntProperty(BatteryManager.BATTERY_PROPERTY_STATUS)
    return status == BatteryManager.BATTERY_STATUS_CHARGING
}

private fun getPlugType(): Int {
    val intentFilter = IntentFilter(Intent.ACTION_BATTERY_CHANGED)
    val batteryStatus = reactApplicationContext.registerReceiver(null, intentFilter)
    return batteryStatus?.getIntExtra(BatteryManager.EXTRA_PLUGGED, -1) ?: -1
}

override fun getIsACBatteryCharge(): Boolean {
    return getPlugType() == BatteryManager.BATTERY_PLUGGED_AC
}

override fun getIsUSBBatteryCharge(): Boolean {
    return getPlugType() == BatteryManager.BATTERY_PLUGGED_USB
}


private fun getMemoryInfo(): ActivityManager.MemoryInfo {
    val activityManager = reactApplicationContext
        .getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
    val memoryInfo = ActivityManager.MemoryInfo()
    activityManager.getMemoryInfo(memoryInfo)
    return memoryInfo
}

override fun getIsLowMemory(): Boolean {
    return getMemoryInfo().lowMemory
}

override fun getAvailableMemory(): String {
    return getMemoryInfo().availMem.toString()
}

override fun getTotalMemory(): String {
    return getMemoryInfo().totalMem.toString()
}



  companion object {
    const val NAME = NativeRnTurboDeviceInfoSpec.NAME
  }
}
