//
// Created by Anton Matosov on 9/28/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import Masonry

open class AutolayoutContainerView: UIView {

    open override func addSubview(_ subview: UIView) {
        super.addSubview(subview)

        subview.mas_makeConstraints {
            make in
            make.edges.equalTo()(self)
        }
    }
}
