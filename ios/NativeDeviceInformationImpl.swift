

import Foundation
import UIKit

@objcMembers
public class NativeDeviceInformationImpl: NSObject {

  private var lowMemoryFlag: Bool = false

  public override init() {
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
  public func getDeviceBrand() -> String { return "Apple" }
  public func getDeviceManufacturer() -> String { return "Apple" }
  public func getOsName() -> String { return "iOS" }
  public func getOsVersion() -> String { return UIDevice.current.systemVersion }
  public func getDevice() -> String { return hardwareIdentifier() }
  public func getHardware() -> String { return hardwareIdentifier() }
  public func getDeviceModel() -> String { return hardwareIdentifier() }
  public func getProduct() -> String { return hardwareIdentifier() }

  public func getReadableVersion() -> String {
    let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "unknown"
    let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "unknown"
    return "\(version) (build \(build))"
  }

  // Battery — boxed as NSNumber, matching the fix that resolved your crash
  public func getIsBatteryCharging() -> NSNumber {
    let charging = UIDevice.current.batteryState == .charging
    return NSNumber(value: charging)
  }

  public func getIsACBatteryCharge() -> NSNumber { return getIsBatteryCharging() }
  public func getIsUSBBatteryCharge() -> NSNumber { return getIsBatteryCharging() }

  public func getBatteryPercentage() -> NSNumber {
    let level = UIDevice.current.batteryLevel
    let result = level < 0 ? 0.0 : Double(level * 100)
    return NSNumber(value: result)
  }

  // Memory
  public func getIsLowMemory() -> NSNumber {
    return NSNumber(value: lowMemoryFlag)
  }

  public func getTotalMemory() -> String {
    return String(ProcessInfo.processInfo.physicalMemory)
  }

  public func getAvailableMemory() -> String {
    return String(os_proc_available_memory())
  }
}
