//
// Created by Anton Matosov on 12/26/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import ReactiveCocoa
import Rex
import UIToolKit
import UtilsKit


postfix func --> <P: PropertyType>(property: P) -> P.Value {
    return property.value
}

class FlightBookViewController: UICollectionViewController {

    private lazy var flightBook = FlightLogViewModel()
    @IBOutlet weak var flowLayout: UICollectionViewFlowLayout!

    override func viewWillAppear(animated: Bool) {
        super.viewWillAppear(animated)

        self.flowLayout.itemSize.width = self.view.frame.width;
        self.flowLayout.estimatedItemSize = self.flowLayout.itemSize

        self.flightBook.records.producer.skip(1).startWithNext {
            _ in
            self.collectionView?.reloadData()
        }
    }

    override func preferredStatusBarStyle() -> UIStatusBarStyle {
        return .LightContent;
    }

    override func numberOfSectionsInCollectionView(collectionView: UICollectionView) -> Int {
        return 1
    }

    override func collectionView(collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.flightBook.records-->.count
    }

    override func collectionView(collectionView: UICollectionView, cellForItemAtIndexPath indexPath: NSIndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCellWithReuseIdentifier("cell", forIndexPath: indexPath) as! FlightBookCell

        return cell
    }

    override func collectionView(collectionView: UICollectionView, canMoveItemAtIndexPath indexPath: NSIndexPath) -> Bool {
        return false
    }

    override func collectionView(collectionView: UICollectionView, moveItemAtIndexPath sourceIndexPath: NSIndexPath, toIndexPath destinationIndexPath: NSIndexPath) {
    }

}
