//
//  Created by Anton Matosov on 9/27/15.
//  Copyright © 2015 RPxCopter Team. All rights reserved.
//

import UIKit

extension UIView {
    @nonobjc static let defaultAnimationDuration: TimeInterval = 0.25
    @nonobjc static let fadeAnimationDuration: TimeInterval = 0.2

    class func rpx_animateWithDefaultDuration(_ animations: @escaping () -> Void) {
        UIView.animate(withDuration: UIView.defaultAnimationDuration, animations: animations)
    }

    func rpx_animateLayoutWithDefaultDuration() {
        UIView.rpx_animateWithDefaultDuration({
            self.layoutIfNeeded()
        })
    }

    func rpx_fadeIn(_ completion: (() -> Void)! = nil) {
        self.isHidden = false
        UIView.animate(withDuration: UIView.fadeAnimationDuration, animations: {
            self.alpha = 1.0
        }, completion: {
            _ in
            if let completionBlock = completion {
                completionBlock()
            }
        })
    }

    func rpx_fadeOut(_ completion: (() -> Void)! = nil) {
        UIView.animate(withDuration: UIView.fadeAnimationDuration, animations: {
            self.alpha = 0.0
        }, completion: {
            _ in
            self.isHidden = true
            if let completionBlock = completion {
                completionBlock()
            }
        })
    }
}
