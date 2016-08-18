//
// Created by Anton Matosov on 8/17/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

extension UICollectionView {

    public func register(nibWithCellNamed name: String) {
        let nib = UINib(nibName: name, bundle: nil)

        self.registerNib(nib, forCellWithReuseIdentifier: name)
    }
}
