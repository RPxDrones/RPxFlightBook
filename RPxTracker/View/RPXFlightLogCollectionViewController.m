//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import "RPxFlightLogCollectionViewController.h"
#import "RPxFlightLogCollectionViewCell.h"
#import "RPxFlightLogEntryViewModel.h"
#import "RPxFlightLogViewModel.h"
#import <ReactiveCocoa/ReactiveCocoa.h>

static const CGFloat kFlightLogCellHeight = 60.f;
static const CGFloat kFlightLogCellRecommendedWidth = 320.f;

@interface RPxFlightLogCollectionViewController () <UICollectionViewDelegateFlowLayout>

@property(assign, nonatomic) NSInteger numberOfColumns;

@end

@implementation RPxFlightLogCollectionViewController

- (void)viewDidLoad {
  [super viewDidLoad];

  [self updateColumnsCountForSize:self.view.frame.size];
  self.viewModel = [RPxFlightLogViewModel new];

  RAC(self.indexPathController, items) = RACObserve(self.viewModel, logEntries);
}

- (void)updateColumnsCountForSize:(CGSize)size {

  self.numberOfColumns = (NSInteger)floor(size.width / kFlightLogCellRecommendedWidth);
}

- (void)collectionView:(UICollectionView*)collectionView
         configureCell:(RPxFlightLogCollectionViewCell*)cell
           atIndexPath:(NSIndexPath*)indexPath {
  cell.viewModel = [self.indexPathController.dataModel itemAtIndexPath:indexPath];
}

- (CGSize)collectionView:(UICollectionView*)collectionView
                  layout:(UICollectionViewLayout*)collectionViewLayout
  sizeForItemAtIndexPath:(NSIndexPath*)indexPath {

  CGFloat width = CGRectGetWidth(self.view.frame);

  return CGSizeMake(width / self.numberOfColumns, kFlightLogCellHeight);
}

- (void)viewWillTransitionToSize:(CGSize)size
       withTransitionCoordinator:(id<UIViewControllerTransitionCoordinator>)coordinator {
  [super viewWillTransitionToSize:size withTransitionCoordinator:coordinator];

  [self updateColumnsCountForSize:size];
  [self.collectionViewLayout invalidateLayout];
  [coordinator animateAlongsideTransition:^(id<UIViewControllerTransitionCoordinatorContext> context) {
       [self.collectionView layoutIfNeeded];
   }
                               completion:nil];
}

@end
