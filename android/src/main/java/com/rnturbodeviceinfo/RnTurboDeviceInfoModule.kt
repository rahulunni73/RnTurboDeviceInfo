package com.rnturbodeviceinfo

import com.facebook.react.bridge.ReactApplicationContext

class RnTurboDeviceInfoModule(reactContext: ReactApplicationContext) :
  NativeRnTurboDeviceInfoSpec(reactContext) {

  override fun multiply(a: Double, b: Double): Double {
    return a * b
  }

  companion object {
    const val NAME = NativeRnTurboDeviceInfoSpec.NAME
  }
}
