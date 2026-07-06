//
//  RnTurboDeviceInfoImpl.swift
//  RnTurboDeviceInfo
//
//  Created by Ospyn on 03/07/26.
//

import Foundation
import UIKit

@objcMembers
class RnTurboDeviceInfoImpl: NSObject {

  private var lowMemoryFlag = false

  override init() {
    super.init()
    UIDevice.current.isBatteryMonitoringEnabled = true
    NotificationCenter.default.addObserver(
      self,
      selector: #selector(handleMemoryWarning),
      name: UIApplication.didReceiveMemoryWarningNotification,
      object: nil
    )
  }

  @objc private func handleMemoryWarning() {
    lowMemoryFlag = true
  }

  private func getHardwareIdentifier() -> String {
    var systemInfo = utsname()
    uname(&systemInfo)
    let machineMirror = Mirror(reflecting: systemInfo.machine)
    return machineMirror.children.reduce("") { partial, element in
      guard let value = element.value as? Int8, value != 0 else { return partial }
      return partial + String(UnicodeScalar(UInt8(value)))
    }
  }

  // Device identity
  func getDeviceBrand() -> String { return "Apple" }
  func getDeviceManufacturer() -> String { return "Apple" }
  func getOsName() -> String { return "iOS" }
  func getOsVersion() -> String { return UIDevice.current.systemVersion }
  func getDevice() -> String { return getHardwareIdentifier() }
  func getHardware() -> String { return getHardwareIdentifier() }
  func getDeviceModel() -> String { return getHardwareIdentifier() }
  func getProduct() -> String { return getHardwareIdentifier() }

  func getReadableVersion() -> String {
    let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "unknown"
    let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "unknown"
    return "\(version) (build \(build))"
  }

  // Battery
  func getIsBatteryCharging() -> Bool {
    return UIDevice.current.batteryState == .charging
  }

  func getIsACBatteryCharge() -> Bool {
    return getIsBatteryCharging()
  }

  func getIsUSBBatteryCharge() -> Bool {
    return getIsBatteryCharging()
  }

  func getBatteryPercentage() -> Double {
    let level = UIDevice.current.batteryLevel
    return level < 0 ? 0.0 : Double(level * 100)
  }

  // Memory
  func getIsLowMemory() -> Bool {
    return lowMemoryFlag
  }

  func getTotalMemory() -> String {
    return String(ProcessInfo.processInfo.physicalMemory)
  }

  func getAvailableMemory() -> String {
    return String(os_proc_available_memory())
  }
}
