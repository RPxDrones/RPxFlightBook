//
// Created by Anton Matosov on 1/24/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

internal class AlertWindow: UIWindow {
    static let sharedInstance = AlertWindow()

    private convenience init() {
        self.init(frame: UIScreen.mainScreen().bounds)
    }

    private override init(frame: CGRect) {
        super.init(frame: frame)

        self.windowLevel = UIWindowLevelStatusBar

        self.autoresizingMask = [.FlexibleWidth, .FlexibleHeight]
        self.userInteractionEnabled = true
        self.autoresizesSubviews = true
        self.opaque = false

        self.rootViewController = UIViewController()
        self.hidden = false
    }

    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)

        self.windowLevel = UIWindowLevelStatusBar;
    }

    internal func present(alertView: AlertView) {
        self.rootViewController!.presentViewController(alertView.controller,
                animated: true,
                completion: nil)
    }

    override internal func hitTest(point: CGPoint, withEvent event: UIEvent?) -> UIView?
    {
        var result = super.hitTest(point, withEvent: event)
        if result == self
        {
            result = nil
        }
        return result
    }
}
