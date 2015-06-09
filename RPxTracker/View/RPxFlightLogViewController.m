//
//  RPxFlightLogViewController.m
//  RPxTracker
//
//  Created by Anton Matosov [CTR] on 6/9/15.
//  Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <HTPressableButton/HTPressableButton.h>
#import <ReactiveCocoa/ReactiveCocoa.h>
#import "RPxFlightLogViewController.h"
#import "RPxFlightLogViewModel.h"
#import "NSLayoutConstraint+RPxAdditions.h"
#import "UIView+RPxAnimations.h"

@interface RPxFlightLogViewController ()

@property(weak, nonatomic) IBOutlet NSLayoutConstraint* slideOutConstraint;
@property(weak, nonatomic) IBOutlet HTPressableButton* editButton;

@end

@implementation RPxFlightLogViewController

- (void)viewDidLoad {
  [super viewDidLoad];

  self.editButton.rac_command = [[RACCommand alloc] initWithEnabled:RACObserve(self.viewModel.logEntries, count)
                                                        signalBlock:^(id input) {
                                                            [self.slideOutConstraint rpx_togglePriority];
                                                            [self.view rpx_animateLayoutWithDefaultDuration];
                                                            
                                                            return [RACSignal empty];
                                                        }];
}


@end
