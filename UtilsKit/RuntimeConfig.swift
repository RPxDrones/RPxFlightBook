//
//  Created by Anton Matosov on 12/5/15.
//  Copyright © 2015 RPxCopter Team. All rights reserved.
//

import Foundation

enum AppConfiguration {
    case debug
    case testFlight
    case appStore
}

public struct RuntimeConfig {
    fileprivate static let isTestFlight = Bundle.main.appStoreReceiptURL?.lastPathComponent == "sandboxReceipt"
    fileprivate static let hasEmbeddedProvisionProfile = Bundle.main.path(forResource: "embedded", ofType: "mobileprovision") != nil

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
            return .debug
        } else if self.isTestFlight || self.hasEmbeddedProvisionProfile {
            return .testFlight
        } else {
            return .appStore
        }
    }
}
