//
// Created by Anton Matosov on 1/24/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

open class AlertView {

    public init() {

    }

    open func show() {
        AlertWindow.sharedInstance.present(self)
    }

    internal let controller: UIAlertController = {
        let controller = UIAlertController(title: "Title", message: "Message", preferredStyle: .alert)
        controller.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        return controller
    }()
}
