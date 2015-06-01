//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import "FlightLogCollectionViewController.h"
#import "FlightLogCollectionViewCell.h"
#import "FlightLogEntryViewModel.h"
#import "FlightLogViewModel.h"

static const float kFlighLogCellHeight = 60.f;

@interface FlightLogCollectionViewController () <UICollectionViewDelegateFlowLayout>

@property(assign, nonatomic) BOOL isVertical;

@end

@implementation FlightLogCollectionViewController

- (void)viewDidLoad {
  [super viewDidLoad];

  self.isVertical = CGRectGetWidth(self.view.frame) < CGRectGetHeight(self.view.frame);
  self.viewModel = [FlightLogViewModel new];
  self.indexPathController.items = self.viewModel.logEntries;
}

- (void)collectionView:(UICollectionView*)collectionView
         configureCell:(FlightLogCollectionViewCell*)cell
           atIndexPath:(NSIndexPath*)indexPath {
  cell.viewModel = [self.indexPathController.dataModel itemAtIndexPath:indexPath];
}

- (CGSize)collectionView:(UICollectionView*)collectionView
                  layout:(UICollectionViewLayout*)collectionViewLayout
  sizeForItemAtIndexPath:(NSIndexPath*)indexPath {

  CGFloat width = CGRectGetWidth(self.view.frame);

  return CGSizeMake(self.isVertical ? width : width / 2, kFlighLogCellHeight);
}

- (void)viewWillTransitionToSize:(CGSize)size
       withTransitionCoordinator:(id<UIViewControllerTransitionCoordinator>)coordinator {
  [super viewWillTransitionToSize:size withTransitionCoordinator:coordinator];

  self.isVertical = size.width < size.height;
  [self.collectionViewLayout invalidateLayout];
  [coordinator animateAlongsideTransition:^(id<UIViewControllerTransitionCoordinatorContext> context) {
       [self.collectionView layoutIfNeeded];
   }
                               completion:nil];
}


@end
