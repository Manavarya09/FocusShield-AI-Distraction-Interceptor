#import "DistractionEngineManager.h"
#import <CoreML/CoreML.h>

@interface DistractionEngineManager () <DeviceActivityMonitorDelegate>

@property (nonatomic, strong) DeviceActivityMonitor *monitor;
@property (nonatomic, assign) NSTimeInterval sessionLength;
@property (nonatomic, assign) NSInteger switchesPerMinute;
@property (nonatomic, assign) NSInteger reopenCount;
@property (nonatomic, assign) NSInteger unlockFrequency;

@end

@implementation DistractionEngineManager

+ (instancetype)sharedManager {
    static DistractionEngineManager *shared = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        shared = [[self alloc] init];
    });
    return shared;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        self.monitor = [[DeviceActivityMonitor alloc] init];
        self.monitor.delegate = self;
    }
    return self;
}

- (void)startMonitoring {
    [self.monitor startMonitoring];
}

- (void)stopMonitoring {
    [self.monitor stopMonitoring];
}

- (NSDictionary *)getFeatureVector {
    // Simulate feature extraction
    return @{
        @"session_length": @(self.sessionLength),
        @"switches_per_minute": @(self.switchesPerMinute),
        @"reopen_count": @(self.reopenCount),
        @"time_of_day": @([[NSDate date] timeIntervalSince1970]),
        @"consecutive_social_minutes": @(0), // Placeholder
        @"unlock_frequency": @(self.unlockFrequency)
    };
}

- (NSString *)classifyDistraction:(NSDictionary *)features {
    // Rule-based classification
    NSInteger switches = [features[@"switches_per_minute"] integerValue];
    NSInteger reopens = [features[@"reopen_count"] integerValue];
    
    if (switches > 10 || reopens > 5) {
        return @"High Distraction Loop";
    } else if (switches > 5 || reopens > 2) {
        return @"Distracted";
    } else {
        return @"Focused";
    }
}

// Delegate methods
- (void)deviceActivityMonitor:(DeviceActivityMonitor *)monitor didDetectActivity:(DeviceActivity *)activity {
    // Update features based on activity
    self.sessionLength += activity.duration;
    self.switchesPerMinute += 1; // Simplified
    // etc.
}

@end
