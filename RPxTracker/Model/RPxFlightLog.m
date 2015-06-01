//
// Created by Anton Matosov [CTR] on 6/1/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "RPxFlightLog.h"
#import "RPxFlightLogRecord.h"
#import "RPxBattery.h"
#import "RPxRCModel.h"
#import <MagicalRecord/CoreData+MagicalRecord.h>

@implementation RPxFlightLog

- (instancetype)init {
  self = [super init];
  if (self) {
    [MagicalRecord saveWithBlock:^(NSManagedObjectContext* localContext) {
        [self pupulateTestDataInContext:localContext];
    }
                   completion:^(BOOL success, NSError *error) {
                       self.records = [RPxFlightLogRecord MR_findAllSortedBy:@"startTime"
                                                               ascending:NO];
                   }
    ];
  }

  return self;
}

- (void)pupulateTestDataInContext:(NSManagedObjectContext*)localContext {
  [RPxFlightLogRecord MR_truncateAllInContext:localContext];

  RPxBattery* battery = [RPxBattery insertInManagedObjectContext:localContext];
  battery.image = UIImagePNGRepresentation([UIImage imageNamed:@"BatterySample"]);
  battery.name = @"Sample battery";

  RPxRCModel* model = [RPxRCModel insertInManagedObjectContext:localContext];
  model.image = UIImagePNGRepresentation([UIImage imageNamed:@"CopterSample"]);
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
};

@end
