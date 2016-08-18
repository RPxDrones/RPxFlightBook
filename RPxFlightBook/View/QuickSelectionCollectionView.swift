//
// Created by Anton Matosov on 8/10/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit
import UICollectionViewRightAlignedLayout

class QuickSelectionCollectionViewController : UICollectionViewController {
    var presenter = QuickSelectionPresenter()

    @IBInspectable var rightToLeft: Bool = false

    override func viewDidLoad() {
        super.viewDidLoad()

//        self.collectionView?.register

        if let collectionView = self.collectionView {
            let layout = UICollectionViewRightAlignedLayout()

            if let sourceLayout = collectionView.collectionViewLayout as? UICollectionViewFlowLayout {
                layout.minimumLineSpacing = sourceLayout.minimumLineSpacing
                layout.minimumInteritemSpacing = sourceLayout.minimumInteritemSpacing
                layout.itemSize = sourceLayout.itemSize
                layout.estimatedItemSize = sourceLayout.estimatedItemSize
                layout.scrollDirection = sourceLayout.scrollDirection
                layout.headerReferenceSize = sourceLayout.headerReferenceSize
                layout.footerReferenceSize = sourceLayout.footerReferenceSize
                layout.sectionInset = sourceLayout.sectionInset
                layout.sectionHeadersPinToVisibleBounds = sourceLayout.sectionHeadersPinToVisibleBounds
                layout.sectionFootersPinToVisibleBounds = sourceLayout.sectionFootersPinToVisibleBounds
            }

            self.collectionView?.collectionViewLayout = layout
        }
    }

    override func collectionView(_ collectionView: UICollectionView!, didSelectItemAtIndexPath indexPath: NSIndexPath!) {
        print("selected item \(indexPath)")
    }

    override func collectionView(_ collectionView: UICollectionView!, numberOfItemsInSection section: Int) -> Int {
        return self.presenter.items.count + 1
    }

    override func collectionView(_ collectionView: UICollectionView!, cellForItemAtIndexPath indexPath: NSIndexPath!) -> UICollectionViewCell {
        if indexPath.row < self.presenter.items.count
        {
            let cell = collectionView.dequeueReusableCellWithReuseIdentifier("QuickSelectCell", forIndexPath: indexPath) as! QuickSelectionCollectionViewCell

            let item = self.presenter.items[indexPath.row];
            cell.image.image = item.image
            cell.title.text  = item.name
            return cell
        }
        else
        {
            return collectionView.dequeueReusableCellWithReuseIdentifier("QuickSelectAddNewCell", forIndexPath: indexPath)
        }
    }
}
