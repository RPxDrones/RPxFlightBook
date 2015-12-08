//
//  Created by Anton Matosov on 12/5/15.
//  Copyright © 2015 RPxCopter Team. All rights reserved.
//

import Foundation

enum AppConfiguration {
    case Debug
    case TestFlight
    case AppStore
}

public struct RuntimeConfig {
    private static let isTestFlight = NSBundle.mainBundle().appStoreReceiptURL?.lastPathComponent == "sandboxReceipt"
    private static let hasEmbeddedProvisionProfile = NSBundle.mainBundle().pathForResource("embedded", ofType: "mobileprovision") != nil

    // This can be used to add debug statements.
    static var isDebug: Bool {
        #if DEBUG
            return true
        #else
            return false
        #endif
    }

    static var appConfiguration: AppConfiguration {
        if self.isDebug {
            return .Debug
        } else if self.isTestFlight || self.hasEmbeddedProvisionProfile {
            return .TestFlight
        } else {
            return .AppStore
        }
    }
}