#import "RPxFlightLogRecord.h"
#import "RPxRCModel.h"
#import "RPxBattery.h"
#import "RPxStopwatch.h"

@interface RPxFlightLogRecord ()

// Private interface goes here.

@end

@implementation RPxFlightLogRecord

- (void)setupWithModel:(RPxRCModel*)model
               battery:(RPxBattery*)battery
             stopwatch:(RPxStopwatch*)stopwatch {
  self.model = model;
  self.battery = battery;
  self.startTime = stopwatch.startTime;
  self.duration = @(stopwatch.timeElapsed);
}

@end
