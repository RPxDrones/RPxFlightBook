//
// Created by Anton Matosov on 1/24/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import UIKit

class NavigationController: UINavigationController {

    @available(iOS 7.0, *)
    override var preferredStatusBarStyle : UIStatusBarStyle {
        return self.topViewController!.preferredStatusBarStyle()
    }

    @available(iOS 7.0, *)
    override var prefersStatusBarHidden : Bool {
        return self.topViewController!.prefersStatusBarHidden()
    }

    @available(iOS 7.0, *)
    override var preferredStatusBarUpdateAnimation : UIStatusBarAnimation {
        return self.topViewController!.preferredStatusBarUpdateAnimation()
    }

    @available(iOS 6.0, *)
    override internal var shouldAutorotate : Bool {
        return self.topViewController!.shouldAutorotate()
    }

    @available(iOS 6.0, *)
    override internal var supportedInterfaceOrientations : UIInterfaceOrientationMask {
        return self.topViewController!.supportedInterfaceOrientations()
    }

    @available(iOS 6.0, *)
    override internal var preferredInterfaceOrientationForPresentation : UIInterfaceOrientation {
        return self.topViewController!.preferredInterfaceOrientationForPresentation()
    }
}
