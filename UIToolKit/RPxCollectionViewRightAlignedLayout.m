// Copyright (c) 2014 Giovanni Lodi
//
// Permission is hereby granted, free of charge, to any person obtaining a copy of
// this software and associated documentation files (the "Software"), to deal in
// the Software without restriction, including without limitation the rights to
// use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of
// the Software, and to permit persons to whom the Software is furnished to do so,
// subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS
// FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR
// COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
// IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
// CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

#import "RPxCollectionViewRightAlignedLayout.h"

@implementation UICollectionViewLayoutAttributes (RPxRightAligned)

- (void)rightAlignFrameOnWidth:(CGFloat)width
{
    CGRect frame = self.frame;
    frame.origin.x = width - frame.size.width;
    self.frame = frame;
}

@end

#pragma mark -

@interface RPxCollectionViewRightAlignedLayout ()

@property(strong, nonatomic) NSArray<UICollectionViewLayoutAttributes *>* cellAttributes;

@end

@implementation RPxCollectionViewRightAlignedLayout

#pragma mark - UICollectionViewLayout

- (void)invalidateLayout {
  [super invalidateLayout];

  self.cellAttributes = nil;
}

- (void)prepareLayout {
  [super prepareLayout];

  if (!self.cellAttributes) {
    CGRect content = {};
    content.size = self.collectionViewContentSize;

    NSArray *originalAttributes = [super layoutAttributesForElementsInRect:content];
    NSMutableArray *updatedAttributes = [NSMutableArray arrayWithArray:originalAttributes];

    [originalAttributes enumerateObjectsUsingBlock:^(UICollectionViewLayoutAttributes *attributes, NSUInteger index, BOOL* stop) {
        if (attributes.representedElementCategory == UICollectionElementCategoryCell) {
          updatedAttributes[index] = [self layoutAttributesForItemAtIndexPath:attributes.indexPath];
        }
    }];

    self.cellAttributes = updatedAttributes;
  }
}


- (NSArray *)layoutAttributesForElementsInRect:(CGRect)rect {
  NSMutableArray *visibleCells = [NSMutableArray arrayWithCapacity:self.cellAttributes.count];
  for (UICollectionViewLayoutAttributes* attributes in self.cellAttributes) {
    if (CGRectIntersectsRect(rect, attributes.frame)) {
      [visibleCells addObject:attributes];
    }
  }
  return visibleCells;
}

- (CGFloat)contentWidth {
    return MAX(self.collectionViewContentSize.width, self.collectionView.frame.size.width);
}

- (UICollectionViewLayoutAttributes *)layoutAttributesForItemAtIndexPath:(NSIndexPath *)indexPath {
    UICollectionViewLayoutAttributes* currentItemAttributes = [[super layoutAttributesForItemAtIndexPath:indexPath] copy];
    currentItemAttributes.hidden = NO;

    BOOL isFirstItemInSection = indexPath.item == 0;

    if (isFirstItemInSection) {
        [currentItemAttributes rightAlignFrameOnWidth:self.contentWidth];
        return currentItemAttributes;
    }

    NSIndexPath* previousIndexPath = [NSIndexPath indexPathForItem:indexPath.item-1 inSection:indexPath.section];
    CGRect previousFrame = [self layoutAttributesForItemAtIndexPath:previousIndexPath].frame;
    CGRect currentFrame = currentItemAttributes.frame;
    CGRect strecthedCurrentFrame = CGRectMake(0,
                                              currentFrame.origin.y,
                                              self.contentWidth,
                                              currentFrame.size.height);
    // if the current frame, once left aligned to the left and stretched to the full collection view
    // widht intersects the previous frame then they are on the same line
    BOOL isFirstItemInRow = !CGRectIntersectsRect(previousFrame, strecthedCurrentFrame);

    if (isFirstItemInRow) {
        [currentItemAttributes rightAlignFrameOnWidth:self.contentWidth];
        return currentItemAttributes;
    }

    CGFloat previousFrameLeftPoint = previousFrame.origin.x;
    CGRect frame = currentItemAttributes.frame;
    CGFloat minimumInteritemSpacing = [self evaluatedMinimumInteritemSpacingForItemAtIndex:indexPath.row];
    frame.origin.x = previousFrameLeftPoint - minimumInteritemSpacing - frame.size.width;
    currentItemAttributes.frame = frame;
    return currentItemAttributes;
}

- (CGFloat)evaluatedMinimumInteritemSpacingForItemAtIndex:(NSInteger)index
{
    if ([self.collectionView.delegate respondsToSelector:@selector(collectionView:layout:minimumInteritemSpacingForSectionAtIndex:)]) {
        id<UICollectionViewDelegateFlowLayout> delegate = (id<UICollectionViewDelegateFlowLayout>)self.collectionView.delegate;

        return [delegate collectionView:self.collectionView
                                 layout:self
minimumInteritemSpacingForSectionAtIndex:index];
    } else {
        return self.minimumInteritemSpacing;
    }
}

@end
