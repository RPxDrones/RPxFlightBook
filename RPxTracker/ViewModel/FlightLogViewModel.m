//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "FlightLogViewModel.h"
#import "FlightLogEntryViewModel.h"

@implementation FlightLogViewModel

- (instancetype)init {
  self = [super init];
  if (self) {
    _logEntries = @[[FlightLogEntryViewModel new],
      [FlightLogEntryViewModel new],
      [FlightLogEntryViewModel new],
      [FlightLogEntryViewModel new],
      [FlightLogEntryViewModel new],
      [FlightLogEntryViewModel new],
      [FlightLogEntryViewModel new],
      [FlightLogEntryViewModel new],
      [FlightLogEntryViewModel new],
      [FlightLogEntryViewModel new],
      [FlightLogEntryViewModel new],
      [FlightLogEntryViewModel new]];
  }

  return self;
}


@end
