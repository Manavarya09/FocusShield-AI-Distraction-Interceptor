#import "FocusScoreManager.h"

@implementation FocusScoreManager

+ (instancetype)sharedManager {
    static FocusScoreManager *shared = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        shared = [[self alloc] init];
    });
    return shared;
}

- (NSInteger)calculateFocusScoreWithDistractionMinutes:(NSInteger)distractionMinutes
                                     deepWorkSessions:(NSInteger)deepWorkSessions
                                   interventionIgnored:(NSInteger)interventionIgnored {
    NSInteger score = 100;
    score -= distractionMinutes * 2; // weight
    score += deepWorkSessions * 10; // bonus
    score -= interventionIgnored * 5; // penalty
    return MAX(0, MIN(100, score));
}

@end
