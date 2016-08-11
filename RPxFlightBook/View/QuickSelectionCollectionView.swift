//
// Created by Anton Matosov on 8/10/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

class QuickSelectionCollectionView : UICollectionView, UICollectionViewDataSource, UICollectionViewDelegate {
    var presenter = QuickSelectionPresenter()

    override init(frame: CGRect, collectionViewLayout layout: UICollectionViewLayout) {
        super.init(frame: frame, collectionViewLayout: layout)

        self.setup()
    }

    override required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)

        self.setup()
    }

    private func setup() {
        self.delegate = self
        self.dataSource = self
    }

    func collectionView(_ collectionView: UICollectionView!, didSelectItemAtIndexPath indexPath: NSIndexPath!) {
        print("selected item \(indexPath)")

    }

    func collectionView(_ collectionView: UICollectionView!, numberOfItemsInSection section: Int) -> Int {
        return self.presenter.items.count + 1
    }

    func collectionView(_ collectionView: UICollectionView!, cellForItemAtIndexPath indexPath: NSIndexPath!) -> UICollectionViewCell! {
        if indexPath.row < self.presenter.items.count
        {
            let cell = collectionView.dequeueReusableCellWithReuseIdentifier("QuickSelectCell", forIndexPath: indexPath) as! QuickSelectionCollectionViewCell

            cell.image.image = self.presenter.items[indexPath.row].image
            return cell
        }
        else
        {
            return collectionView.dequeueReusableCellWithReuseIdentifier("QuickSelectAddNewCell", forIndexPath: indexPath)
        }
    }
}
