//
//  UIView+RPxAnimations.swift
//  RPxTracker
//
//  Created by Anton Matosov [CTR] on 9/27/15.
//  Copyright © 2015 RPxCopter Team. All rights reserved.
//

import UIKit

extension UIView {
    @nonobjc static let defaultAnimationDuration: NSTimeInterval = 0.25
    @nonobjc static let fadeAnimationDuration: NSTimeInterval = 0.2

    class func rpx_animateWithDefaultDuration(animations: Void -> Void) {
        UIView.animateWithDuration(UIView.defaultAnimationDuration, animations: animations)
    }

    func rpx_animateLayoutWithDefaultDuration() {
        UIView.rpx_animateWithDefaultDuration({
            self.layoutIfNeeded()
        })
    }

    func rpx_fadeIn(completion: (() -> Void)! = nil) {
        self.hidden = false
        UIView.animateWithDuration(UIView.fadeAnimationDuration, animations: {
            self.alpha = 1.0
        }, completion: {
            _ in
            if let completionBlock = completion {
                completionBlock()
            }
        })
    }

    func rpx_fadeOut(completion: (() -> Void)! = nil) {
        UIView.animateWithDuration(UIView.fadeAnimationDuration, animations: {
            self.alpha = 0.0
        }, completion: {
            _ in
            self.hidden = true
            if let completionBlock = completion {
                completionBlock()
            }
        })
    }
}
