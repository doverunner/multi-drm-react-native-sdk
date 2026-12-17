#import <React/RCTBridgeModule.h>
//#import "FairPlayReactNativeSdkBridge.h"
//#import <React/RCTBridgeModule.h>

@interface RCT_EXTERN_REMAP_MODULE(NativeMultiDrmSdkModule, FairPlayReactNativeSdk, NSObject)

RCT_EXTERN_METHOD(initialize:(NSString *)siteId
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(release:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(setMultiDrmEvents:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(getObjectForContent:(NSDictionary *)data
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(getDownloadState:(NSDictionary *)data
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(addStartDownload:(NSDictionary *)data
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(resumeDownloads:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(cancelDownloads:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(pauseDownloads:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(removeDownload:(NSDictionary *)data
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(removeLicense:(NSDictionary *)data
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(needsMigrateDatabase:(NSDictionary *)data
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(migrateDatabase:(NSDictionary *)data
                  resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(reDownloadCertification:resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);

RCT_EXTERN_METHOD(updateSecureTime:resolver:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject);


@end

// Identifies this React Native wrapper to the native SDK, which looks the class up at runtime.
// The class and property names are part of that lookup and must not be renamed.
// Kept in this file so it is always linked together with the module registration above.
// DR_WRAPPER_VERSION is provided by the podspec from the version in package.json.
#ifdef DR_WRAPPER_VERSION

#define DR_STRINGIFY_(value) #value
#define DR_STRINGIFY(value) DR_STRINGIFY_(value)

@interface DoveRunnerWrapperInfo : NSObject
@property (class, nonatomic, readonly) NSString *wrapperName;
@property (class, nonatomic, readonly) NSString *wrapperVersion;
@end

@implementation DoveRunnerWrapperInfo

+ (NSString *)wrapperName {
    return @"react-native-sdk";
}

+ (NSString *)wrapperVersion {
    return @"v" DR_STRINGIFY(DR_WRAPPER_VERSION);
}

@end

#endif
