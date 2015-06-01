//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "RPxFlightLogViewModel.h"
#import "RPxFlightLogEntryViewModel.h"
#import "RPxFlightLog.h"
#import "RPxFlightLogRecord.h"
#import <ReactiveCocoa/ReactiveCocoa.h>

@interface RPxFlightLogViewModel ()
{
  NSMutableArray* _logEntries;
}

@property(strong, nonatomic) RPxFlightLog* model;

@end


@implementation RPxFlightLogViewModel

- (instancetype)init {
  self = [super init];
  if (self) {
    _model = [RPxFlightLog new];

    [RACObserve(_model, records) subscribeNext:^(NSArray* records) {
        [self willChangeValueForKey:@keypath(self, logEntries)];
        _logEntries = [NSMutableArray new];
        [records enumerateObjectsUsingBlock:^(RPxFlightLogRecord* record, NSUInteger idx, BOOL* stop) {

            [_logEntries addObject:[[RPxFlightLogEntryViewModel alloc] initWithRecord:record]];
        }];
        [self didChangeValueForKey:@keypath(self, logEntries)];
    }];
  }

  return self;
}


@end
