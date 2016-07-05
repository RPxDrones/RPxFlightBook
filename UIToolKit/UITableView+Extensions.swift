//
// Created by Anton Matosov on 7/4/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

extension UITableView {
    @IBInspectable var addFakeFooter: Bool {
        get {
            return self.tableFooterView != nil
        }
        set {
            if newValue {
                self.tableFooterView = UIView()
            } else {
                self.tableFooterView = nil
            }
        }
    }
}
