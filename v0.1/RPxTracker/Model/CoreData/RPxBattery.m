#import "RPxBattery.h"
#import <UIKit/UIKit.h>

@interface RPxBattery ()

// Private interface goes here.

@end

@implementation RPxBattery

+ (instancetype)createSampleBatteryInContext:(NSManagedObjectContext*)context {
  RPxBattery* battery = [self insertInManagedObjectContext:context];
  battery.image = [UIImage imageNamed:@"BatterySample"];
  battery.name = @"Sample battery";
  return battery;
}

- (UIImage*)image {
  return [UIImage imageWithData:self.imageData];
}

- (void)setImage:(UIImage*)image {
  self.imageData = UIImagePNGRepresentation(image);
}

@end
