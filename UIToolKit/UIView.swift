//
// Created by Anton Matosov on 9/27/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import ReactiveCocoa
import ReactiveSwift
import ReactiveCocoa

extension Reactive where Base: UIView {
    /// Wraps and negates view's `hidden` value in a bindable property.
    public var isVisible: BindingTarget<Bool> {
        return makeBindingTarget { $0.isHidden = !$1 }
    }
    
    public var isHiddenAnimated: BindingTarget<Bool> {
        return makeBindingTarget { self.setVisibleAnimated(view: $0, visible: !$1) }
    }
    
    public var isVisibleAnimated: BindingTarget<Bool> {
        return makeBindingTarget { self.setVisibleAnimated(view: $0, visible: $1) }
    }
    
    fileprivate func setVisibleAnimated(view: UIView, visible : Bool) {
        UIView.animate(withDuration: 0.3, animations: {
            view.alpha = visible ? 1.0 : 0.0
            view.isHidden = !visible;
        })
    }
}

