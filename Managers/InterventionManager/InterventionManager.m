#import "InterventionManager.h"
#import <UIKit/UIKit.h>

@implementation InterventionManager

+ (instancetype)sharedManager {
    static InterventionManager *shared = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        shared = [[self alloc] init];
    });
    return shared;
}

- (void)triggerInterventionForDistraction:(NSString *)distractionLevel {
    if ([distractionLevel isEqualToString:@"High Distraction Loop"]) {
        [self showBreathingAnimation];
    } else if ([distractionLevel isEqualToString:@"Distracted"]) {
        [self showReflectionPrompt];
    }
}

- (void)showBreathingAnimation {
    // Simple alert for now
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Take a Breath"
                                                                   message:@"You've entered a distraction loop. Take 20 seconds to breathe."
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"Continue" style:UIAlertActionStyleDefault handler:nil]];
    [[UIApplication sharedApplication].keyWindow.rootViewController presentViewController:alert animated:YES completion:nil];
}

- (void)showReflectionPrompt {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Is this intentional?"
                                                                   message:@"Are you intentionally using this app?"
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"Yes" style:UIAlertActionStyleDefault handler:nil]];
    [alert addAction:[UIAlertAction actionWithTitle:@"No, return to focus" style:UIAlertActionStyleCancel handler:nil]];
    [[UIApplication sharedApplication].keyWindow.rootViewController presentViewController:alert animated:YES completion:nil];
}

@end
