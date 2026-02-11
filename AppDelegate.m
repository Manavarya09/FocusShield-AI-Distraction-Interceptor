#import "AppDelegate.h"
#import "Controllers/DashboardViewController.h"
#import "Managers/DistractionEngineManager/DistractionEngineManager.h"

@interface AppDelegate ()

@end

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // Override point for customization after application launch.
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    DashboardViewController *dashboardVC = [[DashboardViewController alloc] init];
    UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:dashboardVC];
    self.window.rootViewController = navController;
    [self.window makeKeyAndVisible];
    
    // Start distraction monitoring
    [[DistractionEngineManager sharedManager] startMonitoring];
    
    return YES;
}

- (void)applicationWillResignActive:(UIApplication *)application {
    // Sent when the application is about to move from active to inactive state.
}

- (void)applicationDidEnterBackground:(UIApplication *)application {
    // Use this method to release shared resources, save user data.
}

- (void)applicationWillEnterForeground:(UIApplication *)application {
    // Called as part of the transition from the background to the active state.
}

- (void)applicationDidBecomeActive:(UIApplication *)application {
    // Restart any tasks that were paused.
}

- (void)applicationWillTerminate:(UIApplication *)application {
    // Called when the application is about to terminate.
}

@end
