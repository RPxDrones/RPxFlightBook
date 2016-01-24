//
// Created by Anton Matosov on 1/24/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import UIToolKit

class RPxFlightBookCell : UICollectionViewCell {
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

    
    @IBAction func favoriteTapped(sender: AnyObject) {
        let alert = AlertView()
        alert.show()
    }
}
