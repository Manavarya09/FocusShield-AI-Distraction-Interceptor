#import <Foundation/Foundation.h>
#import <DeviceActivity/DeviceActivity.h>
#import <FamilyControls/FamilyControls.h>

@interface DistractionEngineManager : NSObject

+ (instancetype)sharedManager;

- (void)startMonitoring;
- (void)stopMonitoring;
- (NSDictionary *)getFeatureVector;
- (NSString *)classifyDistraction:(NSDictionary *)features;

@end
