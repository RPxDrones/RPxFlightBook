//
// Created by Anton Matosov [CTR] on 5/28/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <Foundation/Foundation.h>

@class RPxRCModel;
@class RPxBattery;
@class RPxRCModelViewModel;
@class RPxBatteryViewModel;

@interface RPxStopwatchViewModel : NSObject

@property(strong, nonatomic) NSString* currentTime;
@property(strong, nonatomic) NSString* startPauseTitle;
@property(strong, nonatomic) NSString* flightLog;
@property(readonly, nonatomic) BOOL hasDataToSave;

@property(strong, nonatomic) RPxRCModelViewModel* rcModelViewModel;
@property(strong, nonatomic) RPxBatteryViewModel* batteryViewModel;

- (void)startOrPause;
- (void)start;
- (void)pause;
- (void)reset;

- (void)store;

@end
