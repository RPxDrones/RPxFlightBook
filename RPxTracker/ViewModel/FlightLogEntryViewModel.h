//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <Foundation/Foundation.h>

@class UIImage;

@interface FlightLogEntryViewModel : NSObject

@property(strong, nonatomic) UIImage* batteryImage;
@property(strong, nonatomic) UIImage* modelImage;
@property(strong, nonatomic) NSString* startDateTime;
@property(strong, nonatomic) NSString* durationTime;

@end
