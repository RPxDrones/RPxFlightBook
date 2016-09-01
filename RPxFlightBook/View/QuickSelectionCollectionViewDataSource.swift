//
// Created by Anton Matosov on 8/10/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

class QuickSelectionCollectionViewDataSource: NSObject, UICollectionViewDataSource {

    weak var presenter: QuickSelectionPresenter!
    @IBOutlet weak var collectionView: UICollectionView!

    override init() {
        super.init()

        self.collectionView.register(nibWithCellNamed: "QuickSelectCell")
        self.collectionView.register(nibWithCellNamed: "QuickSelectAddNewCell")

        presenter.items.producer.startWithNext({
            newItems in
            self.collectionView.reloadData()
            let newItem = NSIndexPath(forItem: newItems.count - 1, inSection: 0)
            self.collectionView.scrollToItemAtIndexPath(newItem,
                    atScrollPosition: [.CenteredHorizontally],
                    animated: false)
        })
    }

    func collectionView(_ collectionView: UICollectionView!, didSelectItemAtIndexPath indexPath: NSIndexPath!) {
        print("selected item \(indexPath)")

        if indexPath.row == self.presenter.items.value.count {
            self.presenter.addNewItem()
        } else {
            presenter.selectedItem(atIndex: indexPath.row)
        }
    }

    func collectionView(_ collectionView: UICollectionView!, numberOfItemsInSection section: Int) -> Int {
        return self.presenter.items.value.count + 1
    }

    func collectionView(_ collectionView: UICollectionView!, cellForItemAtIndexPath indexPath: NSIndexPath!) -> UICollectionViewCell {
        if indexPath.row < self.presenter.items.value.count {
            let cell = collectionView.dequeueReusableCellWithReuseIdentifier("QuickSelectCell", forIndexPath: indexPath) as! QuickSelectionCollectionViewCell

            let item = self.presenter.items.value[indexPath.row];
            cell.image.image = item.image
            cell.title.text = item.name
            return cell
        } else {
            return collectionView.dequeueReusableCellWithReuseIdentifier("QuickSelectAddNewCell", forIndexPath: indexPath)
        }
    }


}
