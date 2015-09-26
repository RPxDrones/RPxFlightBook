//
// Created by Anton Matosov [CTR] on 6/9/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface UIView (RPxAnimations)

+ (void)rpx_animateWithDefaultDuration:(void (^)(void))animations;

- (void)rpx_animateLayoutWithDefaultDuration;

@end
