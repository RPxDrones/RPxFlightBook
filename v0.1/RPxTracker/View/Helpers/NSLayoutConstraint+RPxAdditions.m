//
// Created by Anton Matosov [CTR] on 6/9/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "NSLayoutConstraint+RPxAdditions.h"

static const int kPriorityAlmostRequired = 999;
static const int kPriorityIgnoreMe = 1;

@implementation NSLayoutConstraint (RPxAdditions)

- (void)rpx_togglePriority {
  self.priority = self.priority == kPriorityAlmostRequired ? kPriorityIgnoreMe : kPriorityAlmostRequired;
}

- (void)rpx_setEnabled:(BOOL)enabled {
  self.priority = enabled ? kPriorityAlmostRequired : kPriorityIgnoreMe;
}

@end
