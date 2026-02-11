#import "DashboardViewController.h"
#import "Managers/DistractionEngineManager/DistractionEngineManager.h"
#import "Managers/FocusScoreManager/FocusScoreManager.h"
#import "Managers/InterventionManager/InterventionManager.h"

@interface DashboardViewController ()

@property (nonatomic, strong) UILabel *focusScoreLabel;
@property (nonatomic, strong) UILabel *distractionMinutesLabel;
@property (nonatomic, strong) UILabel *interventionCountLabel;

@end

@implementation DashboardViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    self.title = @"FocusShield Dashboard";
    
    // Initialize labels
    self.focusScoreLabel = [[UILabel alloc] init];
    self.focusScoreLabel.textAlignment = NSTextAlignmentCenter;
    self.focusScoreLabel.font = [UIFont systemFontOfSize:24];
    
    self.distractionMinutesLabel = [[UILabel alloc] init];
    self.distractionMinutesLabel.textAlignment = NSTextAlignmentCenter;
    
    self.interventionCountLabel = [[UILabel alloc] init];
    self.interventionCountLabel.textAlignment = NSTextAlignmentCenter;
    
    // Add to view
    [self.view addSubview:self.focusScoreLabel];
    [self.view addSubview:self.distractionMinutesLabel];
    [self.view addSubview:self.interventionCountLabel];
    
    [self updateDashboard];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat width = self.view.frame.size.width;
    CGFloat height = 50;
    CGFloat y = 100;
    
    self.focusScoreLabel.frame = CGRectMake(0, y, width, height);
    self.distractionMinutesLabel.frame = CGRectMake(0, y + height, width, height);
    self.interventionCountLabel.frame = CGRectMake(0, y + 2*height, width, height);
}

- (void)updateDashboard {
    // Get data from managers
    NSDictionary *features = [[DistractionEngineManager sharedManager] getFeatureVector];
    NSString *distractionLevel = [[DistractionEngineManager sharedManager] classifyDistraction:features];
    
    NSInteger distractionMinutes = 45; // Placeholder
    NSInteger deepWorkSessions = 2; // Placeholder
    NSInteger interventionIgnored = 1; // Placeholder
    
    NSInteger focusScore = [[FocusScoreManager sharedManager] calculateFocusScoreWithDistractionMinutes:distractionMinutes
                                                                                       deepWorkSessions:deepWorkSessions
                                                                                     interventionIgnored:interventionIgnored];
    
    self.focusScoreLabel.text = [NSString stringWithFormat:@"Focus Score: %ld", (long)focusScore];
    self.distractionMinutesLabel.text = [NSString stringWithFormat:@"Distraction Minutes: %ld", (long)distractionMinutes];
    self.interventionCountLabel.text = [NSString stringWithFormat:@"Interventions: %ld", (long)interventionIgnored];
    
    // Trigger intervention if needed
    if ([distractionLevel isEqualToString:@"High Distraction Loop"] || [distractionLevel isEqualToString:@"Distracted"]) {
        [[InterventionManager sharedManager] triggerInterventionForDistraction:distractionLevel];
    }
}

@end
