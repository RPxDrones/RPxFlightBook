//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "RPxFlightLogViewModel.h"
#import "RPxFlightLogEntryViewModel.h"

@implementation RPxFlightLogViewModel

- (instancetype)init {
  self = [super init];
  if (self) {
    _logEntries = @[[RPxFlightLogEntryViewModel new],
      [RPxFlightLogEntryViewModel new],
      [RPxFlightLogEntryViewModel new],
      [RPxFlightLogEntryViewModel new],
      [RPxFlightLogEntryViewModel new],
      [RPxFlightLogEntryViewModel new],
      [RPxFlightLogEntryViewModel new],
      [RPxFlightLogEntryViewModel new],
      [RPxFlightLogEntryViewModel new],
      [RPxFlightLogEntryViewModel new],
      [RPxFlightLogEntryViewModel new],
      [RPxFlightLogEntryViewModel new]];
  }

  return self;
}


@end
