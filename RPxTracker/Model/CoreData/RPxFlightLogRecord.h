#import "_RPxFlightLogRecord.h"

@class RPxRCModel;
@class RPxBattery;
@class RPxStopwatch;

@interface RPxFlightLogRecord : _RPxFlightLogRecord

- (void)setupWithModel:(RPxRCModel*)model
               battery:(RPxBattery*)battery
             stopwatch:(RPxStopwatch*)stopwatch;

@end
