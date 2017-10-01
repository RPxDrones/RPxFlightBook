//
// Created by Anton Matosov on 1/24/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import UIToolKit

class FlightBookCell: UICollectionViewCell {
    @IBOutlet weak var copterImageView: UIImageView!
    @IBOutlet weak var batteryImageView: UIImageView!
    @IBOutlet weak var title: UILabel!
    @IBOutlet weak var copterName: UILabel!
    @IBOutlet weak var batteryName: UILabel!
    @IBOutlet weak var favorite: UIButton!

    @IBOutlet weak var durationValue: UILabel!
    @IBOutlet weak var dateValue: UILabel!
    @IBOutlet weak var windValue: UILabel!
    @IBOutlet weak var crashedValue: UILabel!


    @IBAction func favoriteTapped(_ sender: AnyObject) {
        self.favorite.isSelected = !self.favorite.isSelected
    }

    @available(iOS 8.0, *)
    override func preferredLayoutAttributesFitting(_ layoutAttributes: UICollectionViewLayoutAttributes) -> UICollectionViewLayoutAttributes {
        let attributes = super.preferredLayoutAttributesFitting(layoutAttributes)

        let fittingSize = CGSize(width: layoutAttributes.size.width, height: 10000)
        attributes.size = self.contentView.systemLayoutSizeFitting(fittingSize,
                withHorizontalFittingPriority: UILayoutPriorityRequired,
                verticalFittingPriority: UILayoutPriorityFittingSizeLevel);

        return attributes
    }

}
