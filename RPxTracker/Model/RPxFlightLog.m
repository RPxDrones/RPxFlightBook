//
// Created by Anton Matosov [CTR] on 6/1/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "RPxFlightLog.h"
#import "RPxFlightLogRecord.h"
#import "RPxBattery.h"
#import "RPxRCModel.h"
#import "NSNotificationCenter+RACSupport.h"
#import <MagicalRecord/CoreData+MagicalRecord.h>
#import <ReactiveCocoa/ReactiveCocoa.h>

@implementation RPxFlightLog

- (instancetype)init {
  self = [super init];
  if (self) {

    [[[[NSNotificationCenter defaultCenter] rac_addObserverForName:NSManagedObjectContextObjectsDidChangeNotification
                                                            object:[NSManagedObjectContext MR_defaultContext]]
      takeUntil:[self rac_willDeallocSignal]]
      subscribeNext:^(NSNotification *notification) {
          [self fetchAllRecords];
      }
    ];

//    [self deleteAllRecords];

#if 1
    [MagicalRecord saveWithBlock:^(NSManagedObjectContext* localContext) {
        [self pupulateTestDataInContext:localContext];
    }];
#endif

    [self fetchAllRecords];
  }

  return self;
}

- (void)fetchAllRecords {
  self.records = [RPxFlightLogRecord MR_findAllSortedBy:@"startTime"
                                                      ascending:NO];
}

- (void)pupulateTestDataInContext:(NSManagedObjectContext*)localContext {
  [RPxFlightLogRecord MR_truncateAllInContext:localContext];

  RPxBattery* battery = [RPxBattery insertInManagedObjectContext:localContext];
  battery.image = [UIImage imageNamed:@"BatterySample"];
  battery.name = @"Sample battery";

  RPxRCModel* model = [RPxRCModel insertInManagedObjectContext:localContext];
  model.image = [UIImage imageNamed:@"CopterSample"];
  model.name = @"Sample Copter";
  model.batteries = [NSSet setWithArray:@[battery]];

  int i = 15;
  while (--i) {
    RPxFlightLogRecord* record = [RPxFlightLogRecord insertInManagedObjectContext:localContext];
    record.battery = battery;
    record.model = model;
    record.startTime = [NSDate new];
    record.duration = @(500.1234);
  }
}

- (void)deleteAllRecords {
  [RPxFlightLogRecord MR_truncateAll];
}


@end
