import RnTurboDeviceInfo from '../specs/NativeRnTurboDeviceInfo';

const MODEL_NAMES: Record<string, string> = {
  'iPhone14,5': 'iPhone 13',
  'iPhone14,2': 'iPhone 13 Pro',
  'iPhone14,3': 'iPhone 13 Pro Max',
  'iPhone14,4': 'iPhone 13 mini',
  'iPhone14,7': 'iPhone 14',
  'iPhone14,8': 'iPhone 14 Plus',
  'iPhone15,2': 'iPhone 14 Pro',
  'iPhone15,3': 'iPhone 14 Pro Max',
  'iPhone15,4': 'iPhone 15',
  'iPhone15,5': 'iPhone 15 Plus',
  'iPhone16,1': 'iPhone 15 Pro',
  'iPhone16,2': 'iPhone 15 Pro Max',
  'iPhone17,3': 'iPhone 16',
  'iPhone17,4': 'iPhone 16 Plus',
  'iPhone17,1': 'iPhone 16 Pro',
  'iPhone17,2': 'iPhone 16 Pro Max',
};



export function getDeviceBrand(): string {
  return RnTurboDeviceInfo.getDeviceBrand();
}

export function getDevice(): string {
  return RnTurboDeviceInfo.getDevice();
}

export function getDeviceModel(): string {
  //return RnTurboDeviceInfo.getDeviceModel();
  const rawIdentifier = RnTurboDeviceInfo.getDeviceModel();
  return MODEL_NAMES[rawIdentifier] ?? rawIdentifier;
}

export function getDeviceManufacturer(): string {
  return RnTurboDeviceInfo.getDeviceManufacturer();
}

export function getProduct(): string {
  return RnTurboDeviceInfo.getProduct();
}

export function getHardware(): string {
  return RnTurboDeviceInfo.getHardware();
}

export function getOsName(): string {
  return RnTurboDeviceInfo.getOsName();
}

export function getOsVersion(): string {
  return RnTurboDeviceInfo.getOsVersion();
}

export function getReadableVersion(): string {
  return RnTurboDeviceInfo.getReadableVersion();
}

export function getIsBatteryCharging(): boolean | undefined {
  return RnTurboDeviceInfo.getIsBatteryCharging();
}

export function getIsUSBBatteryCharge(): boolean  | undefined{
  return RnTurboDeviceInfo.getIsUSBBatteryCharge();
}

export function getIsACBatteryCharge(): boolean  | undefined{
  return RnTurboDeviceInfo.getIsACBatteryCharge();
}

export function getBatteryPercentage(): number  | undefined{
  return RnTurboDeviceInfo.getBatteryPercentage();
}

export function getIsLowMemory(): boolean  | undefined{
  return RnTurboDeviceInfo.getIsLowMemory();
}

export function getAvailableMemory(): string {
  return RnTurboDeviceInfo.getAvailableMemory();
}

export function getTotalMemory(): string {
  return RnTurboDeviceInfo.getTotalMemory();
}