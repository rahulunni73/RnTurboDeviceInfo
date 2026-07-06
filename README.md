# rn-turbo-device-info

A lightweight React Native **Turbo Module** for reading native device information — battery, memory, and hardware/OS identity — built entirely on the **New Architecture** (JSI + Codegen). No legacy Bridge support, no third-party native dependencies.

> Built as a learning project to understand Turbo Modules end to end — Codegen, JSI, Kotlin and Objective-C++ implementations — rather than wrapping an existing library.

## Features

- ✅ Fully typed, Codegen-generated native interface (no manual bridging code)
- ✅ Android implementation in Kotlin
- ✅ iOS implementation in Objective-C++
- ✅ Zero third-party native dependencies
- ✅ Device identity, battery, and memory diagnostics in one module

## Requirements

- React Native **0.82+** (New Architecture is mandatory as of this version; this library has no old-architecture fallback)
- iOS 15+ / Android API 24+ *(adjust to match your actual `podspec`/`build.gradle` minimums)*

## Installation

```sh
npm install rn-turbo-device-info
# or
yarn add rn-turbo-device-info
```

iOS additionally requires a pod install:

```sh
cd ios && pod install
```

No further linking steps needed — autolinking handles the rest.

## Usage

```ts
import {
  getDeviceBrand,
  getDeviceModel,
  getOsName,
  getOsVersion,
  getBatteryPercentage,
  getIsBatteryCharging,
  getAvailableMemory,
  getTotalMemory,
} from 'rn-turbo-device-info';

console.log(getDeviceBrand());        // "Apple" / "samsung"
console.log(getDeviceModel());        // "iPhone 13" / "SM-G991B"
console.log(getOsName());             // "iOS" / "Android"
console.log(getOsVersion());          // "17.5" / "14"
console.log(getBatteryPercentage());  // 87
console.log(getIsBatteryCharging());  // true
console.log(getAvailableMemory());    // raw bytes, as a string
console.log(getTotalMemory());        // raw bytes, as a string
```

Battery and low-memory values are nullable (`| undefined`) at the type level — always guard against `undefined` before using them in calculations.

## API Reference

| Method | Return type | Description |
|---|---|---|
| `getDeviceBrand()` | `string` | Device brand (e.g. `"Apple"`, `"samsung"`) |
| `getDeviceManufacturer()` | `string` | Manufacturer name |
| `getDeviceModel()` | `string` | Human-readable model name where known (e.g. `"iPhone 13"`), falls back to the raw hardware identifier for unrecognized/new devices |
| `getDevice()` | `string` | Raw device identifier |
| `getHardware()` | `string` | Raw hardware identifier |
| `getProduct()` | `string` | Raw product identifier |
| `getOsName()` | `string` | `"iOS"` or `"Android"` |
| `getOsVersion()` | `string` | OS version string |
| `getReadableVersion()` | `string` | Host app's version + build number |
| `getIsBatteryCharging()` | `boolean \| undefined` | Whether the device is currently charging |
| `getIsACBatteryCharge()` | `boolean \| undefined` | Charging via AC adapter — **see iOS limitation below** |
| `getIsUSBBatteryCharge()` | `boolean \| undefined` | Charging via USB — **see iOS limitation below** |
| `getBatteryPercentage()` | `number \| undefined` | Battery level, 0–100 |
| `getIsLowMemory()` | `boolean \| undefined` | Whether the OS has signaled a low-memory condition |
| `getAvailableMemory()` | `string` | Available memory in raw bytes — **see platform note below** |
| `getTotalMemory()` | `string` | Total device memory in raw bytes |

## Platform notes and known limitations

- **AC vs USB charging (iOS):** Apple provides no public API to distinguish charging source. On iOS, `getIsACBatteryCharge()` and `getIsUSBBatteryCharge()` both mirror `getIsBatteryCharging()`. Android correctly distinguishes both.
- **Available memory (iOS):** uses `os_proc_available_memory()`, which reports how much memory *your app* can safely allocate before risking termination — not true system-wide free RAM (no public API exposes that on iOS). Android's value reflects genuine system-wide available memory via `ActivityManager`.
- **Device identifiers (iOS):** `getDevice()`, `getHardware()`, and `getProduct()` all return the same raw hardware identifier (e.g. `iPhone14,5`), since iOS has no equivalent to Android's distinct `Build.DEVICE`/`Build.HARDWARE`/`Build.PRODUCT` fields. Only `getDeviceModel()` is translated to a friendly name via an internal lookup table; unrecognized (newer) hardware falls back to the raw identifier.
- **Simulator behavior:** on the iOS Simulator, hardware identifier reports the host Mac's chip, and battery/available-memory figures are often `0`, since there's no real battery or equivalent memory pressure model to read. Verify these fields on a physical device.

## Running the example app

```sh
git clone https://github.com/rahulunni73/rn-turbo-device-info.git
cd rn-turbo-device-info
yarn install

# Android
yarn example android

# iOS
cd example/ios && pod install && cd ../..
yarn example ios
```

## Contributing

Issues and pull requests are welcome. Please open an issue describing the change before submitting a large PR.

## License

MIT