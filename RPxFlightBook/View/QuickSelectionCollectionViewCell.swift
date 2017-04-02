//
// Created by Anton Matosov on 8/10/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

class QuickSelectionCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var image: UIImageView!
    @IBOutlet weak var title: UILabel!

    override var isHighlighted: Bool {
        didSet {
            if self.isHighlighted {
                UIView.animate(withDuration: 0.05, animations: {
                    self.contentView.alpha = 0.2
                }) 
            } else {
                UIView.animate(withDuration: 0.25, animations: {
                    self.contentView.alpha = 1
                }) 
            }
        }
    }

}
