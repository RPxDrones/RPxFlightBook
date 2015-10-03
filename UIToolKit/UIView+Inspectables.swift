//
// Created by Anton Matosov [CTR] on 10/3/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit

extension UIView {

    @IBInspectable var cornerRadius : CGFloat {
        get {
            return self.layer.cornerRadius
        }
        set {
            self.layer.cornerRadius = cornerRadius
        }
    }

}
