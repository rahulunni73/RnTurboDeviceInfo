//
//  NativeDeviceInformationImpl.swift
//  RnTurboDeviceInfo
//
//  Created by Ospyn on 06/07/26.
//

import Foundation
import UIKit

@objcMembers
class NativeDeviceInformationImpl: NSObject {

  private var lowMemoryFlag: Bool = false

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

  deinit {
    NotificationCenter.default.removeObserver(self)
  }

  @objc private func handleMemoryWarning() {
    lowMemoryFlag = true
  }

  private func hardwareIdentifier() -> String {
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
  func getDevice() -> String { return hardwareIdentifier() }
  func getHardware() -> String { return hardwareIdentifier() }
  func getDeviceModel() -> String { return hardwareIdentifier() }
  func getProduct() -> String { return hardwareIdentifier() }

  func getReadableVersion() -> String {
    let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "unknown"
    let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "unknown"
    return "\(version) (build \(build))"
  }

  // Battery — boxed as NSNumber, matching the fix that resolved your crash
  func getIsBatteryCharging() -> NSNumber {
    let charging = UIDevice.current.batteryState == .charging
    return NSNumber(value: charging)
  }

  func getIsACBatteryCharge() -> NSNumber { return getIsBatteryCharging() }
  func getIsUSBBatteryCharge() -> NSNumber { return getIsBatteryCharging() }

  func getBatteryPercentage() -> NSNumber {
    let level = UIDevice.current.batteryLevel
    let result = level < 0 ? 0.0 : Double(level * 100)
    return NSNumber(value: result)
  }

  // Memory
  func getIsLowMemory() -> NSNumber {
    return NSNumber(value: lowMemoryFlag)
  }

  func getTotalMemory() -> String {
    return String(ProcessInfo.processInfo.physicalMemory)
  }

  func getAvailableMemory() -> String {
    return String(os_proc_available_memory())
  }
}
