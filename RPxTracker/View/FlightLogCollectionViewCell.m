//
// Created by Anton Matosov [CTR] on 5/31/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "FlightLogCollectionViewCell.h"
#import "FlightLogEntryViewModel.h"
#import <Masonry/Masonry.h>

@interface FlightLogCollectionViewCell ()

@property(weak, nonatomic) IBOutlet UIImageView* batteryImageView;
@property(weak, nonatomic) IBOutlet UIImageView* modelImageView;
@property(weak, nonatomic) IBOutlet UILabel* startDateTimeLabel;
@property(weak, nonatomic) IBOutlet UILabel* durationTimeLabel;

@end

@implementation FlightLogCollectionViewCell

- (void)awakeFromNib {
  [super awakeFromNib];

  [self.contentView mas_makeConstraints:^(MASConstraintMaker* make) {
      make.edges.equalTo(self);
  }];
}

- (void)setViewModel:(FlightLogEntryViewModel*)viewModel {
  if (_viewModel != viewModel) {
    _viewModel = viewModel;

    self.batteryImageView.image = _viewModel.batteryImage;
    self.modelImageView.image = _viewModel.modelImage;
    self.startDateTimeLabel.text = _viewModel.startDateTime;
    self.durationTimeLabel.text = _viewModel.durationTime;
  }
}

- (void)prepareForReuse {
  [super prepareForReuse];

  _viewModel = nil;
  self.batteryImageView.image = nil;
  self.modelImageView.image = nil;
  self.startDateTimeLabel.text = nil;
  self.durationTimeLabel.text = nil;
}

@end
