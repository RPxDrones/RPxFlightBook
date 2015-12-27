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

    override func viewWillAppear(animated: Bool) {
        super.viewWillAppear(animated)

        self.flightBook.doNothing();
    }


    override func preferredStatusBarStyle() -> UIStatusBarStyle {
        return .LightContent;
    }
}
