//
// Created by Anton Matosov [CTR] on 6/1/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface RPxFlightLog : NSObject

@property(strong, nonatomic) NSArray* records;

- (void)deleteAllRecords;

@end
