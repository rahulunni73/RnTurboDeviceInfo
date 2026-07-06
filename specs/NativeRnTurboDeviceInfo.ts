import { TurboModuleRegistry, type TurboModule } from 'react-native';

export interface Spec extends TurboModule {
  getIsBatteryCharging: () => boolean | undefined;
  getIsUSBBatteryCharge: () => boolean | undefined;
  getIsACBatteryCharge: () => boolean | undefined; 
  getIsLowMemory: () => boolean | undefined ;
  getBatteryPercentage: () => number | undefined;
  getAvailableMemory: () => string;
  getTotalMemory: () => string;
  getReadableVersion: () => string;
  getDeviceBrand: () => string;
  getDevice: () => string;
  getDeviceModel: () => string;
  getDeviceManufacturer: () => string;
  getProduct: () => string;
  getOsName: () => string;
  getOsVersion: () => string;
  getHardware: () => string;
}

export default TurboModuleRegistry.getEnforcing<Spec>('RnTurboDeviceInfo');