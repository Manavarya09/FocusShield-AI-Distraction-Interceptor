#import <Foundation/Foundation.h>

@interface UsageMonitorManager : NSObject

+ (instancetype)sharedManager;

- (void)startLogging;
- (void)logAppUsage:(NSString *)appName duration:(NSTimeInterval)duration;

@end
