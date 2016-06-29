//
// Created by Anton Matosov on 9/27/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import Rex
import ReactiveCocoa

extension UIView {
    /// Wraps and negates view's `hidden` value in a bindable property.
    public var rex_visible: MutableProperty<Bool> {
        return associatedProperty(self, key: &visible, initial: { !$0.hidden }, setter: { $0.hidden = !$1 })
    }

    public var rex_visibleAnimated: MutableProperty<Bool> {
        return associatedProperty(self, key: &visibleAnimated,
                initial: {
                    (view) in
                    !view.hidden
                },
                setter: {
                    (view, visible) in

                    if (visible) {
                        view.hidden = false
                        view.alpha = 0.0
                    }

                    UIView.animateWithDuration(0.3,
                            delay: 0,
                            options: .BeginFromCurrentState,
                            animations: {
                                view.alpha = visible ? 1.0 : 0.0
                            },
                            completion: { (completed) in
                                if (completed && !visible)
                                {
                                    view.hidden = true
                                }
                            })
                })
    }
}

private var hiddenAnimated: UInt8 = 0
private var visibleAnimated: UInt8 = 0
private var visible: UInt8 = 0
