//
//  RnTurboDeviceInfo.mm
//  RnTurboDeviceInfo
//

#import "RnTurboDeviceInfo.h"
#import "RnTurboDeviceInfo-Swift.h"

//#import <sys/sysctl.h>
//#import <os/proc.h>



@implementation RnTurboDeviceInfo {
  NativeDeviceInformationImpl *_impl;
}

RCT_EXPORT_MODULE()

- (instancetype)init {
  if (self = [super init]) {
    _impl = [NativeDeviceInformationImpl new];
  }
  return self;
}

- (NSString *)getDeviceBrand { return [_impl getDeviceBrand]; }
- (NSString *)getDeviceManufacturer { return [_impl getDeviceManufacturer]; }
- (NSString *)getOsName { return [_impl getOsName]; }
- (NSString *)getOsVersion { return [_impl getOsVersion]; }
- (NSString *)getDevice { return [_impl getDevice]; }
- (NSString *)getHardware { return [_impl getHardware]; }
- (NSString *)getDeviceModel { return [_impl getDeviceModel]; }
- (NSString *)getProduct { return [_impl getProduct]; }
- (NSString *)getReadableVersion { return [_impl getReadableVersion]; }
- (NSNumber *)getIsBatteryCharging { return [_impl getIsBatteryCharging]; }
- (NSNumber *)getIsACBatteryCharge { return [_impl getIsACBatteryCharge]; }
- (NSNumber *)getIsUSBBatteryCharge { return [_impl getIsUSBBatteryCharge]; }
- (NSNumber *)getBatteryPercentage { return [_impl getBatteryPercentage]; }
- (NSNumber *)getIsLowMemory { return [_impl getIsLowMemory]; }
- (NSString *)getTotalMemory { return [_impl getTotalMemory]; }
- (NSString *)getAvailableMemory { return [_impl getAvailableMemory]; }

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params {
  return std::make_shared<facebook::react::NativeRnTurboDeviceInfoSpecJSI>(params);
}

@end








/*
 
 
 ///pure objective c implementation
 
 
@implementation RnTurboDeviceInfo {
  BOOL _lowMemoryFlag;
}

RCT_EXPORT_MODULE()

- (std::shared_ptr<facebook::react::TurboModule>)getTurboModule:
    (const facebook::react::ObjCTurboModule::InitParams &)params {
  return std::make_shared<facebook::react::NativeRnTurboDeviceInfoSpecJSI>(params);
}

/// Device identity — 8 methods
- (instancetype)init {
  if (self = [super init]) {
    _lowMemoryFlag = NO;
    [UIDevice currentDevice].batteryMonitoringEnabled = YES;
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(handleMemoryWarning)
                                                 name:UIApplicationDidReceiveMemoryWarningNotification
                                               object:nil];
  }
  return self;
}

- (void)dealloc {
  [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (NSString *)hardwareIdentifier {
  size_t size;
  sysctlbyname("hw.machine", NULL, &size, NULL, 0);
  char *machine = (char *)malloc(size);
  sysctlbyname("hw.machine", machine, &size, NULL, 0);
  NSString *identifier = [NSString stringWithUTF8String:machine];
  free(machine);
  return identifier;
}

- (NSString *)getDeviceBrand { return @"Apple"; }
- (NSString *)getDeviceManufacturer { return @"Apple"; }
- (NSString *)getOsName { return @"iOS"; }
- (NSString *)getOsVersion { return [UIDevice currentDevice].systemVersion; }
- (NSString *)getDevice { return [self hardwareIdentifier]; }
- (NSString *)getHardware { return [self hardwareIdentifier]; }
- (NSString *)getDeviceModel { return [self hardwareIdentifier]; }
- (NSString *)getProduct { return [self hardwareIdentifier]; }

- (NSString *)getReadableVersion {
  NSString *version = [[NSBundle mainBundle] infoDictionary][@"CFBundleShortVersionString"];
  NSString *build = [[NSBundle mainBundle] infoDictionary][@"CFBundleVersion"];
  return [NSString stringWithFormat:@"%@ (build %@)", version ?: @"unknown", build ?: @"unknown"];
}

/// Battery — 4 methods
- (NSNumber *)getIsBatteryCharging {
  BOOL charging = [UIDevice currentDevice].batteryState == UIDeviceBatteryStateCharging;
  return @(charging);
}
- (NSNumber *)getIsACBatteryCharge { return [self getIsBatteryCharging]; }
- (NSNumber *)getIsUSBBatteryCharge { return [self getIsBatteryCharging]; }




- (NSNumber *)getBatteryPercentage {
  float level = [UIDevice currentDevice].batteryLevel;
  double result = level < 0 ? 0.0 : (double)(level * 100);
  return @(result);
}

/// Memory — 3 methods
- (void)handleMemoryWarning {
  _lowMemoryFlag = YES;
}

- (NSNumber *)getIsLowMemory {
  return @(_lowMemoryFlag);
}

- (NSString *)getTotalMemory {
  return [NSString stringWithFormat:@"%llu", [NSProcessInfo processInfo].physicalMemory];
}

- (NSString *)getAvailableMemory {
  return [NSString stringWithFormat:@"%zu", os_proc_available_memory()];
}

@end
*/











