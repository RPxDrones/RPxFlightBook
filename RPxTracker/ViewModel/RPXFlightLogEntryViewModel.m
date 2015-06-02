//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "RPxFlightLogEntryViewModel.h"
#import "RPxFlightLogRecord.h"
#import "RPxBattery.h"
#import "RPxRCModel.h"
#import "RPxFormatters.h"

@implementation RPxFlightLogEntryViewModel

- (instancetype)initWithRecord:(RPxFlightLogRecord*)record {
  self = [super init];
  if (self) {
    _batteryImage = record.battery.image;
    _modelImage = record.model.image;

    _startDateTime = [[RPxFormatters sharedInstance] formatDateTime:record.startTime];
    _durationTime = [[RPxFormatters sharedInstance] formatDuration:record.duration];
  }

  return self;
}

@end
