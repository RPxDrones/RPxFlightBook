//
// Created by Anton Matosov on 12/26/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import ReactiveCocoa
import Rex
import UIToolKit

class RPxFlightBookViewController: UICollectionViewController {

    private lazy var flightBook = RPxFlightLog()
    @IBOutlet weak var flowLayout: UICollectionViewFlowLayout!

    override func viewWillAppear(animated: Bool) {
        super.viewWillAppear(animated)

        self.flightBook.doNothing();

        self.flowLayout.itemSize.width = self.view.frame.width;
        self.flowLayout.estimatedItemSize = self.flowLayout.itemSize
    }

    override func preferredStatusBarStyle() -> UIStatusBarStyle {
        return .LightContent;
    }

    override func numberOfSectionsInCollectionView(collectionView: UICollectionView) -> Int {
        return 1
    }

    override func collectionView(collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return flightBook.records.value.count
    }

    override func collectionView(collectionView: UICollectionView, cellForItemAtIndexPath indexPath: NSIndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCellWithReuseIdentifier("cell", forIndexPath: indexPath) as! RPxFlightBookCell

        return cell
    }

    override func collectionView(collectionView: UICollectionView, canMoveItemAtIndexPath indexPath: NSIndexPath) -> Bool {
        return false
    }

    override func collectionView(collectionView: UICollectionView, moveItemAtIndexPath sourceIndexPath: NSIndexPath, toIndexPath destinationIndexPath: NSIndexPath) {
    }

}
