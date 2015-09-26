//
// Created by Anton Matosov [CTR] on 5/28/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface RPxStopwatch : NSObject <NSCopying>

@property(readonly, nonatomic) NSDate* startTime;
@property(readonly, nonatomic) NSTimeInterval timeElapsed;
@property(readonly, nonatomic) BOOL running;

- (void)start;
- (void)pause;
- (void)reset;

@end
