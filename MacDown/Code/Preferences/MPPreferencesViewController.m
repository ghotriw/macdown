//
//  MPPreferencesViewController.m
//  MacDown
//
//  Created by Tzu-ping Chung  on 7/06/2014.
//  Copyright (c) 2014 Tzu-ping Chung . All rights reserved.
//

#import "MPPreferencesViewController.h"
#import "MPPreferences.h"


NSString * const MPDidRequestPreviewRenderNotification =
    @"MPDidRequestPreviewRenderNotificationName";
NSString * const MPDidRequestEditorSetupNotification =
    @"MPDidRequestEditorSetupNotificationName";

@implementation MPPreferencesViewController

- (id)init
{
    return [self initWithNibName:NSStringFromClass(self.class)
                          bundle:nil];
}

- (void)viewDidLoad
{
    [super viewDidLoad];

    // MASPreferences caches the pane bounds on first display. Leave room
    // for all five toolbar items and the current system control sizes.
    NSSize fitting = self.view.fittingSize;
    NSSize size = self.view.frame.size;
    size.width = MAX(520, MAX(size.width, fitting.width));
    size.height = MAX(size.height, fitting.height);
    [self.view setFrameSize:size];
}

- (MPPreferences *)preferences
{
    return [MPPreferences sharedInstance];
}

@end
