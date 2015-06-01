//
// Created by Anton Matosov [CTR] on 5/28/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "RPxStopwatchViewModel.h"
#import "RPxStopwatch.h"
#import <ReactiveCocoa/ReactiveCocoa.h>
#import <Foundation/Foundation.h>

@interface RPxStopwatchViewModel ()

@property(strong, nonatomic) RPxStopwatch* stopwatch;
@property(assign, nonatomic) BOOL hasDataToSave;
@property(strong, nonatomic) NSCalendar* calendar;
@end

@implementation RPxStopwatchViewModel

- (instancetype)init {
  self = [super init];
  if (self) {

    _stopwatch = [RPxStopwatch new];
    _calendar = [NSCalendar new];

    @weakify(self);
    RAC(self, startPauseTitle) = [RACObserve(_stopwatch, running) map:^(NSNumber* isRunning) {
        return isRunning.boolValue ? @"Pause" : @"Start";
    }];

    RAC(self, currentTime) = [RACObserve(_stopwatch, timeElapsed) map:^(NSNumber* timeElapsed) {
        @strongify(self);
        return [self formatTimerTime:timeElapsed];
    }];
  }

  return self;
}


- (void)startOrPause {
  if (self.stopwatch.running) {
    [self pause];
  }
  else {
    [self start];
  }
}

- (void)start {

  [self.stopwatch start];
  self.hasDataToSave = YES;

}

- (NSString*)formatTimerTime:(NSNumber*)time {
  NSDate* timerDate = [NSDate dateWithTimeIntervalSince1970:time.floatValue];
  NSDateFormatter* dateFormatter = [NSDateFormatter new];
  dateFormatter.dateFormat = [self dateFormatForStopwatchTime:timerDate];
  dateFormatter.calendar = self.calendar;
//  dateFormatter.timeZone = [NSTimeZone timeZoneForSecondsFromGMT:0];
  return [dateFormatter stringFromDate:timerDate];
}

- (NSString*)dateFormatForStopwatchTime:(NSDate*)stopwatchTime {
  NSInteger hours = [self.calendar component:NSCalendarUnitHour
                                                   fromDate:stopwatchTime];
  return hours ? @"HH:mm:ss.SS" : @"mm:ss.SS";
}


- (void)pause {
  [self.stopwatch pause];
}

- (void)reset {
  [self.stopwatch reset];
  if (!self.stopwatch.running) {
    self.hasDataToSave = NO;
  }
}

- (void)store {
  NSDateFormatter* dateFormatter = [NSDateFormatter new];
  dateFormatter.dateFormat = @"MMM dd, YYYY HH:mm";

  NSString* logEntry = [NSString stringWithFormat:@"%@: %@",
                                                  [dateFormatter stringFromDate:self.stopwatch.startTime],
                                                  self.currentTime];
  if (self.flightLog) {
    self.flightLog = [self.flightLog stringByAppendingFormat:@"\n%@", logEntry];
  }
  else {
    self.flightLog = logEntry;
  }
}

@end
