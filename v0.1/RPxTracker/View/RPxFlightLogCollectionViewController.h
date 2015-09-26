//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <TLIndexPathTools/TLIndexPathTools.h>

@class RPxFlightLogViewModel;

@interface RPxFlightLogCollectionViewController : TLCollectionViewController

@property(strong, nonatomic) RPxFlightLogViewModel* viewModel;

@end
