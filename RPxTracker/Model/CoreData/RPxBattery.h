#import "_RPxBattery.h"

@class UIImage;

@interface RPxBattery : _RPxBattery {}

+ (instancetype)createSampleBatteryInContext:(NSManagedObjectContext*)context;

@property(strong, nonatomic) UIImage* image;

@end
