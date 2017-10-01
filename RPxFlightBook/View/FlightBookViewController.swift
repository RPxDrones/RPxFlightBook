//
// Created by Anton Matosov on 12/26/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import ReactiveSwift
import ReactiveCocoa
import UIToolKit
import UtilsKit


postfix func --> <P: PropertyProtocol>(property: P) -> P.Value {
    return property.value
}

class FlightBookViewController: UICollectionViewController {

    fileprivate lazy var flightBook = FlightLogViewModel()
    @IBOutlet weak var flowLayout: UICollectionViewFlowLayout!

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)

        self.flowLayout.itemSize.width = self.view.frame.width;
        self.flowLayout.estimatedItemSize = self.flowLayout.itemSize

        self.flightBook.records.producer.skip(first:1).startWithResult {
            _ in
            self.collectionView?.reloadData()
        }
    }

    override var preferredStatusBarStyle : UIStatusBarStyle {
        return .lightContent;
    }

    override func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }

    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.flightBook.records-->.count
    }

    override func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! FlightBookCell

        return cell
    }

    override func collectionView(_ collectionView: UICollectionView, canMoveItemAt indexPath: IndexPath) -> Bool {
        return false
    }

    override func collectionView(_ collectionView: UICollectionView, moveItemAt sourceIndexPath: IndexPath, to destinationIndexPath: IndexPath) {
    }

}
