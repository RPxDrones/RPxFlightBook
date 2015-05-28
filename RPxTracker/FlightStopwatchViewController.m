//
//  Created by Anton Matosov on 5/28/15.
//  Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import "FlightStopwatchViewController.h"
#import "HTPressableButton.h"
#import "UIColor+HTColor.h"
#import "StopwatchViewModel.h"
#import <ReactiveCocoa/ReactiveCocoa.h>

@interface FlightStopwatchViewController ()

@property(weak, nonatomic) IBOutlet UILabel* timeLabel;
@property(weak, nonatomic) IBOutlet HTPressableButton* startPauseTimer;
@property(weak, nonatomic) IBOutlet HTPressableButton* resetTimer;
@property(weak, nonatomic) IBOutlet HTPressableButton* storeTime;

@property(strong, nonatomic) StopwatchViewModel* viewModel;

@end

@implementation FlightStopwatchViewController

- (void)viewDidLoad {
  [super viewDidLoad];

  self.startPauseTimer.buttonColor = [UIColor ht_peterRiverColor];
  self.resetTimer.buttonColor = [UIColor ht_peterRiverColor];
  self.storeTime.buttonColor = [UIColor ht_peterRiverColor];

  self.viewModel = [StopwatchViewModel new];

  RAC(self.timeLabel, text) = RACObserve(self.viewModel, currentTime);

  [RACObserve(self.viewModel, timerIsRunning) subscribeNext:^(NSNumber* isRunning){
      if (isRunning.boolValue) {
        [self.startPauseTimer setTitle:@"Pause" forState:UIControlStateNormal];
      }
      else {
        [self.startPauseTimer setTitle:@"Start" forState:UIControlStateNormal];
      }
  }];

  self.startPauseTimer.rac_command = [[RACCommand alloc] initWithSignalBlock:^(id _) {

      if (self.viewModel.timerIsRunning) {
        [self.viewModel pause];
      }
      else {
        [self.viewModel start];
      }

      return [RACSignal empty];
  }];

  self.resetTimer.rac_command = [[RACCommand alloc] initWithSignalBlock:^(id _) {
      [self.viewModel reset];

      return [RACSignal empty];
  }];

  self.storeTime.rac_command = [[RACCommand alloc] initWithSignalBlock:^(id _) {
      [self.viewModel store];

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
