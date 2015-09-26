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

- (void)viewWillAppear:(BOOL)animated {
  [super viewWillAppear:animated];

  self.viewModel = [RPxFlightLogViewModel new];

  self.editButton.rac_command = self.viewModel.toggleEditing;

  [[self.viewModel.toggleEditing.executing not]
    subscribeNext:^(NSNumber* isExecuting) {
      [self.slideOutConstraint rpx_setEnabled:isExecuting.boolValue];
      [self.view rpx_animateLayoutWithDefaultDuration];
  }];
}


@end
