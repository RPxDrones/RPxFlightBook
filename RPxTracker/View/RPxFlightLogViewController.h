//
//  RPxFlightLogViewController.h
//  RPxTracker
//
//  Created by Anton Matosov [CTR] on 6/9/15.
//  Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <UIKit/UIKit.h>

@class RPxFlightLogViewModel;

@interface RPxFlightLogViewController : UIViewController

@property(strong, nonatomic) RPxFlightLogViewModel* viewModel;

@end
