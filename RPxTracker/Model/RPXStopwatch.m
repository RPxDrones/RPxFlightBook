//
// Created by Anton Matosov [CTR] on 5/28/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "RPxStopwatch.h"
#import <ReactiveCocoa/ReactiveCocoa.h>
#import <BlocksKit/BlocksKit.h>
#import <Foundation/Foundation.h>

@interface RPxStopwatch ()

@property(strong, nonatomic) NSTimer* timer;
@property(assign, nonatomic) NSTimeInterval timeElapsed;
@property(strong, nonatomic) NSDate* startTime;
@property(strong, nonatomic) NSDate* lastUpdate;
@property(assign, nonatomic) BOOL running;

@end


@implementation RPxStopwatch

- (void)setTimer:(NSTimer*)timer {
  _timer = timer;
}

- (void)startOrPause {
  if (self.running) {
    [self pause];
  }
  else {
    [self start];
  }
}

- (void)start {
  @weakify(self);
  self.startTime = [NSDate date];
  self.lastUpdate = self.startTime;
  self.running = YES;
  self.timer = [NSTimer bk_scheduledTimerWithTimeInterval:0.061
                                                    block:^(NSTimer* timer) {
                                                        @strongify(self);
                                                        [self updateTimer];
                                                    }
                                                  repeats:YES];
}

- (void)updateTimer {
  NSDate* currentDate = [NSDate date];
  self.timeElapsed += [currentDate timeIntervalSinceDate:self.lastUpdate];
  self.lastUpdate = currentDate;
}

- (void)pause {
  [self.timer invalidate];
  self.timer = nil;
  self.lastUpdate = nil;
  self.running = NO;
}

- (void)reset {
  self.timeElapsed = 0;
  if (self.running) {
    self.startTime = [NSDate new];
  }
  else {
    self.startTime = nil;
  }
}

#pragma mark - NSCopying

- (id)copyWithZone:(NSZone*)zone {
  RPxStopwatch* copy = [RPxStopwatch new];
  copy.timeElapsed = self.timeElapsed;
  copy.startTime = [self.startTime copy];

  return copy;
}


@end
