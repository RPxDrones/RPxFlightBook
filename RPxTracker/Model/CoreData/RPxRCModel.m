#import "RPxRCModel.h"
#import <UIKit/UIKit.h>

@interface RPxRCModel ()

// Private interface goes here.

@end

@implementation RPxRCModel

- (UIImage*)image {
  return [UIImage imageWithData:self.imageData];
}

- (void)setImage:(UIImage*)image {
  self.imageData = UIImagePNGRepresentation(image);
}

@end
