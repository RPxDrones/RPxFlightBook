//
// Created by Anton Matosov [CTR] on 6/9/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "UIView+RPxAnimations.h"

@implementation UIView (RPxAnimations)

+ (void)rpx_animateWithDefaultDuration:(void (^)(void))animations; {
  [UIView animateWithDuration:0.25 animations:animations];
}

- (void)rpx_animateLayoutWithDefaultDuration {
  [UIView rpx_animateWithDefaultDuration:^{
      [self layoutIfNeeded];
  }];
}


@end
