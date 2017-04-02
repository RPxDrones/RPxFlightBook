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
        return associatedProperty(self, key: &visibleAnimated, initial: { !$0.hidden }, setter: { $0.rex_setVisibleAnimated($1) })
    }

    public var rex_hiddenAnimated: MutableProperty<Bool> {
        return associatedProperty(self, key: &hiddenAnimated, initial: { $0.hidden }, setter: { $0.rex_setVisibleAnimated(!$1) })
    }

    fileprivate func rex_setVisibleAnimated(_ visible : Bool) {
        UIView.animate(withDuration: 0.3, animations: {
            self.alpha = visible ? 1.0 : 0.0
            self.isHidden = !visible;
        }) 
    }
}

private var hiddenAnimated: UInt8 = 0
private var visibleAnimated: UInt8 = 0
private var visible: UInt8 = 0
