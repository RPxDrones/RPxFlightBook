#import "_RPxRCModel.h"

@class UIImage;

@interface RPxRCModel : _RPxRCModel {}

@property(strong, nonatomic) UIImage* image;

+ (instancetype)createSampleModelInContext:(NSManagedObjectContext*)context;
@end
