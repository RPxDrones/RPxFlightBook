//
// Created by Anton Matosov [CTR] on 9/27/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import Rex
import ReactiveCocoa

extension UIView {
    /// Wraps a view's `hidden` value in a bindable property.
    public var rex_hidden: MutableProperty<Bool> {
        return rex_valueProperty(&hidden,
                { [weak self] in self?.hidden ?? false },
                { [weak self] in self?.hidden = $0 })
    }

    /// Wraps and negates view's `hidden` value in a bindable property.
    public var rex_visible: MutableProperty<Bool> {
        return rex_valueProperty(&visible,
                { [weak self] in !(self?.hidden ?? false) },
                { [weak self] in self?.hidden = !$0 })
    }
}

private var hidden: UInt8 = 0
private var visible: UInt8 = 0
