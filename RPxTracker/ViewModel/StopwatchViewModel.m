//
// Created by Anton Matosov [CTR] on 5/28/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "StopwatchViewModel.h"
#import <BlocksKit/BlocksKit.h>
#import <ReactiveCocoa/ReactiveCocoa.h>
#import <Foundation/Foundation.h>

@interface StopwatchViewModel ()

@property(strong, nonatomic) NSTimer* timer;
@property(assign, nonatomic) NSTimeInterval timeInterval;
@property(strong, nonatomic) NSDate* startTime;
@property(strong, nonatomic) NSDate* lastUpdate;
@property(assign, nonatomic) BOOL timerIsRunning;
@property(assign, nonatomic) BOOL hasDataToSave;

@end

@implementation StopwatchViewModel

- (instancetype)init {
  self = [super init];
  if (self) {
    [self updateCurrentTime];
    [self updateStartPauseText];
  }

  return self;
}

- (void)setTimeInterval:(NSTimeInterval)timeInterval {
  _timeInterval = timeInterval;
  [self updateCurrentTime];
}

- (void)setTimer:(NSTimer*)timer {
  _timer = timer;
  [self updateStartPauseText];
}

- (void)updateStartPauseText {
  self.startPauseTitle = self.timer ? @"Pause" : @"Start";
}

- (void)startOrPause {
  if (self.timerIsRunning) {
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
  self.timerIsRunning = YES;
  self.hasDataToSave = YES;
  self.timer = [NSTimer bk_scheduledTimerWithTimeInterval:0.061
                                                    block:^(NSTimer* timer) {
                                                        @strongify(self);
                                                        [self updateTimer];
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
  NSDateFormatter* dateFormatter = [NSDateFormatter new];
  dateFormatter.dateFormat = @"HH:mm:ss.SSS";
  dateFormatter.timeZone = [NSTimeZone timeZoneForSecondsFromGMT:0];
  self.currentTime = [dateFormatter stringFromDate:timerDate];
}

- (void)pause {
  [self.timer invalidate];
  self.timer = nil;
  self.lastUpdate = nil;
  self.timerIsRunning = NO;
}

- (void)reset {
  self.timeInterval = 0;
  if (self.timerIsRunning)
  {
    self.startTime = [NSDate new];
  }
  else {
    self.startTime = nil;
    self.hasDataToSave = NO;
  }
}

- (void)store {
  NSDateFormatter* dateFormatter = [NSDateFormatter new];
  dateFormatter.dateFormat = @"MMM dd, YYYY HH:mm";

  NSString* logEntry = [NSString stringWithFormat:@"%@: %@", [dateFormatter stringFromDate:self.startTime], self.currentTime];
  if (self.flightLog) {
    self.flightLog = [self.flightLog stringByAppendingFormat:@"\n%@", logEntry];
  }
  else {
    self.flightLog = logEntry;
  }
}

@end
