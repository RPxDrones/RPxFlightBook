#import "RPxBattery.h"
#import <UIKit/UIKit.h>

@interface RPxBattery ()

// Private interface goes here.

@end

@implementation RPxBattery

- (UIImage*)image {
  return [UIImage imageWithData:self.imageData];
}

- (void)setImage:(UIImage*)image {
  self.imageData = UIImagePNGRepresentation(image);
}

@end
