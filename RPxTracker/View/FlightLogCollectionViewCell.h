//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <UIKit/UIKit.h>

@class FlightLogEntryViewModel;

@interface FlightLogCollectionViewCell : UICollectionViewCell

@property(strong, nonatomic) FlightLogEntryViewModel* viewModel;

@end
