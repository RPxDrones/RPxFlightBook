//
// Created by Anton Matosov on 1/24/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

internal class AlertWindow: UIWindow {
    static let sharedInstance = AlertWindow()

    fileprivate convenience init() {
        self.init(frame: UIScreen.main.bounds)
    }

    fileprivate override init(frame: CGRect) {
        super.init(frame: frame)

        self.windowLevel = UIWindowLevelStatusBar

        self.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        self.isUserInteractionEnabled = true
        self.autoresizesSubviews = true
        self.isOpaque = false

        self.rootViewController = GlassViewController()
        self.isHidden = false
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)

        self.windowLevel = UIWindowLevelStatusBar;
    }

    internal func present(_ alertView: AlertView) {
        self.rootViewController!.present(alertView.controller,
                animated: true,
                completion: nil)
    }

    override internal func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        var result = super.hitTest(point, with: event)
        if result == self {
            result = nil
        }
        return result
    }
}
