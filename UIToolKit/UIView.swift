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
}

private var hidden: UInt8 = 0
private var visible: UInt8 = 0
