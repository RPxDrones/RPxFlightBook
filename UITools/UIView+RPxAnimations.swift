//
//  UIView+RPxAnimations.swift
//  RPxTracker
//
//  Created by Anton Matosov [CTR] on 9/27/15.
//  Copyright © 2015 RPxCopter Team. All rights reserved.
//

import UIKit

extension UIView {
    class func rpx_animateWithDefaultDuration(animations: Void -> Void) {
        UIView.animateWithDuration(0.25, animations: animations)
    }

    func rpx_animateLayoutWithDefaultDuration() {
        UIView.rpx_animateWithDefaultDuration({
            self.layoutIfNeeded()
        })
    }
}
