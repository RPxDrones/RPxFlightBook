//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "RPxFlightLogEntryViewModel.h"
#import "RPxFlightLogRecord.h"
#import "RPxBattery.h"
#import "RPxRCModel.h"

@implementation RPxFlightLogEntryViewModel

- (instancetype)init {
  self = [super init];
  if (self) {
    _batteryImage = [UIImage imageNamed:@"BatterySample"];
    _modelImage = [UIImage imageNamed:@"CopterSample"];
    _startDateTime = @"May 31 12:54";
    _durationTime = @"00:25:31";
  }

  return self;
}


- (instancetype)initWithRecord:(RPxFlightLogRecord*)record {
  self = [super init];
  if (self) {
    _batteryImage = [UIImage imageWithData:record.battery.image];
    _modelImage = [UIImage imageWithData:record.model.image];

    _startDateTime = @"May 31 12:54";
    _durationTime = @"00:25:31";
//    _startDateTime = record.startTime;
//    _durationTime = record.duration;
  }

  return self;
}

@end
