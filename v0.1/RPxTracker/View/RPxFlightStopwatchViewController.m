//
//  Created by Anton Matosov on 5/28/15.
//  Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "RPxFlightStopwatchViewController.h"
#import "HTPressableButton.h"
#import "UIColor+HTColor.h"
#import "RPxStopwatchViewModel.h"
#import <ReactiveCocoa/ReactiveCocoa.h>

@interface RPxFlightStopwatchViewController ()

@property(weak, nonatomic) IBOutlet UILabel* timeLabel;
@property(weak, nonatomic) IBOutlet HTPressableButton* startPauseTimer;
@property(weak, nonatomic) IBOutlet HTPressableButton* resetTimer;
@property(weak, nonatomic) IBOutlet HTPressableButton* storeTime;

@property(strong, nonatomic) RPxStopwatchViewModel* viewModel;
@property (weak, nonatomic) IBOutlet UILabel *flightLogLabel;

@end

@implementation RPxFlightStopwatchViewController

- (void)viewDidLoad {
  [super viewDidLoad];

  self.startPauseTimer.buttonColor = [UIColor ht_peterRiverColor];
  self.resetTimer.buttonColor = [UIColor ht_pomegranateColor];
  self.storeTime.buttonColor = [UIColor ht_greenSeaColor];

  self.viewModel = [RPxStopwatchViewModel new];

  RAC(self.timeLabel, text) = RACObserve(self.viewModel, currentTime);
  RAC(self.flightLogLabel, text) = RACObserve(self.viewModel, flightLog);
//  RAC(self.saveLogRecord, enabled) = RACObserve(self.viewModel, hasDataToSave);

  [RACObserve(self.viewModel, startPauseTitle) subscribeNext:^(NSString* startPauseTitle){
      [self.startPauseTimer setTitle:startPauseTitle forState:UIControlStateNormal];
  }];

  self.startPauseTimer.rac_command = [[RACCommand alloc] initWithSignalBlock:^(id _) {
      [self.viewModel startOrPause];

      return [RACSignal empty];
  }];

  self.resetTimer.rac_command = [[RACCommand alloc] initWithEnabled:RACObserve(self.viewModel, hasDataToSave)
                                                       signalBlock:^(id _) {
      [self.viewModel reset];

      return [RACSignal empty];
  }];

  self.storeTime.rac_command = [[RACCommand alloc] initWithEnabled:RACObserve(self.viewModel, hasDataToSave)
                                                       signalBlock:^(id _) {
      [self.viewModel store];
      [self.viewModel pause];
      [self.viewModel reset];

      return [RACSignal empty];
  }];
}

- (void)didReceiveMemoryWarning {
  [super didReceiveMemoryWarning];
  // Dispose of any resources that can be recreated.
}

- (IBAction)startPauseTimer:(id)sender {
}

- (IBAction)resetTimerTapped {
}

- (IBAction)storeTimeTapped {
}

@end
