//
// Created by Anton Matosov [CTR] on 6/2/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface RPxFormatters : NSObject

+ (instancetype)sharedInstance;
- (NSString*)formatDateTime:(NSDate*)dateTime;
- (NSString*)formatDuration:(NSNumber*)duration;
- (NSString*)formatDurationTime:(NSDate*)duration;
@end
