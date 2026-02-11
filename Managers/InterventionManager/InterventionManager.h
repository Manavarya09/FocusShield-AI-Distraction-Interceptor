#import <Foundation/Foundation.h>
#import <ManagedSettings/ManagedSettings.h>

@interface InterventionManager : NSObject

+ (instancetype)sharedManager;

- (void)triggerInterventionForDistraction:(NSString *)distractionLevel;

@end
