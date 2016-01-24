//
// Created by Anton Matosov on 1/24/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

public class AlertView {

    public init() {

    }

    public func show() {
        AlertWindow.sharedInstance.present(self)
    }

    internal let controller: UIAlertController = {
        let controller = UIAlertController(title: "Title", message: "Message", preferredStyle: .Alert)
        controller.addAction(UIAlertAction(title: "OK", style: .Default, handler: nil))
        return controller
    }()
}
