#import <Foundation/Foundation.h>

@interface FocusScoreManager : NSObject

+ (instancetype)sharedManager;

- (NSInteger)calculateFocusScoreWithDistractionMinutes:(NSInteger)distractionMinutes
                                     deepWorkSessions:(NSInteger)deepWorkSessions
                                   interventionIgnored:(NSInteger)interventionIgnored;

@end
