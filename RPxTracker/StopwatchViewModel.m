//
// Created by Anton Matosov [CTR] on 5/28/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "StopwatchViewModel.h"
#import <BlocksKit/BlocksKit.h>
#import <ReactiveCocoa/ReactiveCocoa.h>

@interface StopwatchViewModel ()

@property(strong, nonatomic) NSTimer* timer;
@property(assign, nonatomic) NSTimeInterval timeInterval;
@property(strong, nonatomic) NSDate* lastUpdate;
@property(assign, nonatomic) BOOL timerIsRunning;

@end

@implementation StopwatchViewModel

- (instancetype)init {
  self = [super init];
  if (self) {
    [self updateCurrentTime];
  }

  return self;
}


- (void)start {
  @weakify(self);
  self.lastUpdate = [NSDate date];
  self.timerIsRunning = YES;
  self.timer = [NSTimer bk_scheduledTimerWithTimeInterval:0.001
                                                    block:^(NSTimer* timer) {
                                                        @strongify(self);
                                                        [self updateTimer];
                                                        [self updateCurrentTime];
                                                    }
                                                  repeats:YES];

}

- (void)updateTimer {
  NSDate* currentDate = [NSDate date];
  self.timeInterval += [currentDate timeIntervalSinceDate:self.lastUpdate];
  self.lastUpdate = currentDate;
}

- (void)updateCurrentTime {
  NSDate* timerDate = [NSDate dateWithTimeIntervalSince1970:self.timeInterval];
  NSDateFormatter* dateFormatter = [[NSDateFormatter alloc] init];
  dateFormatter.dateFormat = @"HH:mm:ss.SSS";
  dateFormatter.timeZone = [NSTimeZone timeZoneForSecondsFromGMT:0];
  self.currentTime = [dateFormatter stringFromDate:timerDate];
}

- (void)pause {
  [self.timer invalidate];
  self.timer = nil;
  self.timerIsRunning = NO;
}

- (void)reset {
  self.timeInterval = 0;
}

- (void)store {

}

@end
