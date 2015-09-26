//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <ReactiveCocoa/ReactiveCocoa.h>

@interface RPxFlightLogViewModel : NSObject

@property(readonly, nonatomic) NSArray* logEntries;

@property(assign, nonatomic) BOOL inEditMode;

@property(strong, nonatomic) NSString* editButtonTitle;
@property(strong, nonatomic) NSString* sortButtonTitle;
@property(strong, nonatomic) NSString* filterButtonTitle;
@property(strong, nonatomic) NSString* groupButtonTitle;
@property(strong, nonatomic) NSString* deleteAllButtonTitle;

@property (strong, nonatomic) RACCommand *toggleEditing;

@end
