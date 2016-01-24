//
// Created by Anton Matosov on 1/24/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

class GlassView: UIView {

    override internal func hitTest(point: CGPoint, withEvent event: UIEvent?) -> UIView? {
        var result = super.hitTest(point, withEvent: event)
        if result == self {
            result = nil
        }
        return result
    }
}
