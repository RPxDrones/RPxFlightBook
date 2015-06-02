//
// Created by Anton Matosov [CTR] on 5/28/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "RPxStopwatchViewModel.h"
#import "RPxStopwatch.h"
#import "RPxFlightLogRecord.h"
#import "NSManagedObject+MagicalRecord.h"
#import "RPxRCModel.h"
#import "RPxBattery.h"
#import "RPxFormatters.h"
#import "RPxRCModelViewModel+Private.h"
#import "RPxBatteryViewModel+Private.h"
#import <ReactiveCocoa/ReactiveCocoa.h>
#import <MagicalRecord/CoreData+MagicalRecord.h>

@interface RPxStopwatchViewModel ()

@property(strong, nonatomic) RPxStopwatch* stopwatch;
@property(assign, nonatomic) BOOL hasDataToSave;
@end

@implementation RPxStopwatchViewModel

- (instancetype)init {
  self = [super init];
  if (self) {

    _stopwatch = [RPxStopwatch new];

    @weakify(self);
    RAC(self, startPauseTitle) = [RACObserve(_stopwatch, running) map:^(NSNumber* isRunning) {
        return isRunning.boolValue ? @"Pause" : @"Start";
    }];

    RAC(self, currentTime) = [RACObserve(_stopwatch, timeElapsed) map:^(NSNumber* timeElapsed) {
        @strongify(self);
        return [[RPxFormatters sharedInstance] formatDuration:timeElapsed];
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
  RPxStopwatch* stopwatch = [self.stopwatch copy];

  [MagicalRecord saveWithBlock:^(NSManagedObjectContext *localContext){
      RPxFlightLogRecord* record = [RPxFlightLogRecord MR_createInContext:localContext];
      [record setupWithModel:self.rcModelViewModel.model
                     battery:self.batteryViewModel.battery
                   stopwatch:stopwatch];
  }];
}

@end
