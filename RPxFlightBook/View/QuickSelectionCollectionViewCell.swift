//
// Created by Anton Matosov on 8/10/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

class QuickSelectionCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var image: UIImageView!
    @IBOutlet weak var title: UILabel!

    override var highlighted: Bool {
        didSet {
            if self.highlighted {
                UIView.animateWithDuration(0.05) {
                    self.contentView.alpha = 0.2
                }
            } else {
                UIView.animateWithDuration(0.25) {
                    self.contentView.alpha = 1
                }
            }
        }
    }

}
