//
// Created by Anton Matosov [CTR] on 9/28/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import Masonry

public class AutolayoutContainerView: UIView {

    public override func addSubview(subview: UIView) {
        super.addSubview(subview)

        subview.mas_makeConstraints {
            make in
            make.edges.equalTo()(self)
        }
    }
}
