//
// Created by Anton Matosov [CTR] on 6/2/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "RPxFormatters.h"

@interface RPxFormatters ()

@property(strong, nonatomic) NSDateFormatter* dateTimeFormatter;
@property(strong, nonatomic) NSDateFormatter* shortDateTimeFormatter;
@property(strong, nonatomic) NSDateFormatter* durationTimeFormatter;
@property(strong, nonatomic) NSDateFormatter* durationShortTimeFormatter;
@property(strong, nonatomic) NSCalendar* calendar;

@property(nonatomic) NSInteger currentYear;
@end

@implementation RPxFormatters

+ (instancetype)sharedInstance {
  static RPxFormatters* instance;
  static dispatch_once_t predicate;
  dispatch_once(&predicate, ^{
      instance = [[RPxFormatters alloc] init];
  });

  return instance;
}

- (NSString*)formatDateTime:(NSDate*)dateTime {
  NSInteger year = [self.calendar component:NSCalendarUnitYear
                                   fromDate:dateTime];
  NSDateFormatter* formatter = year == self.currentYear ? self.shortDateTimeFormatter : self.dateTimeFormatter;

  return [formatter stringFromDate:dateTime];
}

- (NSDateFormatter*)dateTimeFormatter {
  if (!_dateTimeFormatter) {
    _dateTimeFormatter = [NSDateFormatter new];
    _dateTimeFormatter.dateFormat = @"MMM dd, YYYY HH:mm";
  }
  return _dateTimeFormatter;
}

- (NSDateFormatter*)shortDateTimeFormatter {
  if (!_shortDateTimeFormatter) {
    _shortDateTimeFormatter = [NSDateFormatter new];
    _shortDateTimeFormatter.dateFormat = @"MMM dd, HH:mm";
  }
  return _shortDateTimeFormatter;
}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

- (NSString*)formatDuration:(NSNumber*)time {
  return [self formatDurationTime:[NSDate dateWithTimeIntervalSince1970:time.floatValue]];
}

- (NSString*)formatDurationTime:(NSDate*)duration {
  NSInteger hours = [self.calendar component:NSCalendarUnitHour
                                    fromDate:duration];
  NSDateFormatter* formatter = hours ? self.durationTimeFormatter : self.durationShortTimeFormatter;

  return [formatter stringFromDate:duration];
}

- (NSDateFormatter*)durationTimeFormatter {
  if (!_durationTimeFormatter) {
    _durationTimeFormatter = [NSDateFormatter new];
    _durationTimeFormatter.calendar = self.calendar;
    _durationTimeFormatter.dateFormat = @"HH:mm:ss.SS";
  }
  return _durationTimeFormatter;
}

- (NSDateFormatter*)durationShortTimeFormatter {
  if (!_durationShortTimeFormatter) {
    _durationShortTimeFormatter = [NSDateFormatter new];
    _durationShortTimeFormatter.calendar = self.calendar;
    _durationShortTimeFormatter.dateFormat = @"mm:ss.SS";
  }
  return _durationShortTimeFormatter;
}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

- (NSCalendar*)calendar {
  if (!_calendar) {
    _calendar = [NSCalendar new];
  }
  return _calendar;
}

- (NSInteger)currentYear {
  if (!_currentYear) {
    _currentYear = [self.calendar component:NSCalendarUnitYear
                                   fromDate:[NSDate new]];
  }
  return _currentYear;
}


@end
