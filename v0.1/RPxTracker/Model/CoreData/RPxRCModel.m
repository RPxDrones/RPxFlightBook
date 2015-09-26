#import "RPxRCModel.h"
#import <UIKit/UIKit.h>

@interface RPxRCModel ()

// Private interface goes here.

@end

@implementation RPxRCModel

+ (instancetype)createSampleModelInContext:(NSManagedObjectContext*)context {
  RPxRCModel* rcModel = [self insertInManagedObjectContext:context];
  rcModel.image = [UIImage imageNamed:@"CopterSample"];
  rcModel.name = @"Sample rcModel";
  return rcModel;
}

- (UIImage*)image {
  return [UIImage imageWithData:self.imageData];
}

- (void)setImage:(UIImage*)image {
  self.imageData = UIImagePNGRepresentation(image);
}

@end
