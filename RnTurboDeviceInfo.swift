//
//  RnTurboDeviceInfo.swift
//  RnTurboDeviceInfo
//
//  Created by Ospyn on 03/07/26.
//

import Foundation

@objc(RnTurboDeviceInfo)
class RnTurboDeviceInfo: NSObject, NativeRnTurboDeviceInfoSpec {

  @objc
  static func requiresMainQueueSetup() -> Bool {
    return false
  }

  func getDeviceBrand() -> String {
    return "Apple"
  }

  func getOsName() -> String {
    return "iOS"
  }

  func getOsVersion() -> String {
    return UIDevice.current.systemVersion
  }

  func getReadableVersion() -> String {
    let version = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "unknown"
    let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "unknown"
    return "\(version) (build \(build))"
  }

  func getDeviceManufacturer() -> String {
    return "Apple"
  }

  private func getHardwareIdentifier() -> String {
    var systemInfo = utsname()
    uname(&systemInfo)
    let machineMirror = Mirror(reflecting: systemInfo.machine)
    let identifier = machineMirror.children.reduce("") { partialResult, element in
      guard let value = element.value as? Int8, value != 0 else { return partialResult }
      return partialResult + String(UnicodeScalar(UInt8(value)))
    }
    return identifier
  }

  func getDevice() -> String {
    return getHardwareIdentifier()
  }

  func getHardware() -> String {
    return getHardwareIdentifier()
  }

  func getDeviceModel() -> String {
    return getHardwareIdentifier()
  }
}
