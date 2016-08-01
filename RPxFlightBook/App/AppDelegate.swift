//
//  Created by Anton Matosov on 9/26/15.
//  Copyright © 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import MagicalRecord
import Fabric
import Crashlytics
import mopub_ios_sdk
import StylingKit
import Firebase

@UIApplicationMain

class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?


    func application(application: UIApplication, didFinishLaunchingWithOptions launchOptions: [NSObject:AnyObject]?) -> Bool {
#if !DEBUG
        Fabric.with([Crashlytics.self]) // start crash tracking at first instance
#endif
        Fabric.with([MoPub.self])

        self.setupStyling()

        print("Home director: {}", NSHomeDirectory())
        MagicalRecord.setupCoreDataStackWithAutoMigratingSqliteStoreNamed("RPxFlightBookModel")

        Lookback.setupWithAppToken("G9bxjqRtxzebdAMtB")
        Lookback.sharedLookback().shakeToRecord = true
        Lookback.sharedLookback().feedbackBubbleVisible = false

        FIRApp.configure()

//        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, Int64(3 * Double(NSEC_PER_SEC))), dispatch_get_main_queue()) {
//            Crashlytics.sharedInstance().crash()
//        }

        self.setupInjections()

        return true
    }

    private func setupStyling() {
        StylingKit.sharedKit().startStyling();

        // Issue exists on iOS 9.2 - 9.3.3(latest to date)
        let tableView = UITableView()
        tableView.styleClass = "table-view"
        tableView.layoutIfNeeded()
        UITableView.appearance().backgroundColor = tableView.backgroundColor
    }

    private func setupInjections() {
//        GlobalDataStore.flightLog = FlightBookCoreDataStore()
        GlobalDataStore.flightBook = FlightBookInMemoryDataStore()
    }
}

