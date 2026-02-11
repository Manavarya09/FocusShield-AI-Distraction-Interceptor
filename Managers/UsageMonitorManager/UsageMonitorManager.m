#import "UsageMonitorManager.h"

@interface UsageMonitorManager ()

@property (nonatomic, strong) NSMutableDictionary *usageData;

@end

@implementation UsageMonitorManager

+ (instancetype)sharedManager {
    static UsageMonitorManager *shared = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        shared = [[self alloc] init];
    });
    return shared;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        self.usageData = [NSMutableDictionary dictionary];
    }
    return self;
}

- (void)startLogging {
    // Start background logging
    // For now, placeholder
}

- (void)logAppUsage:(NSString *)appName duration:(NSTimeInterval)duration {
    self.usageData[appName] = @(duration);
}

@end
