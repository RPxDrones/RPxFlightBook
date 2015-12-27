//
// Created by Anton Matosov on 9/26/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import Foundation
import MagicalRecord
import ReactiveCocoa

class RPxFlightLog : NSObject {

    var records = MutableProperty<[RPxFlightLogRecord]>([RPxFlightLogRecord]())

    override init() {
        super.init()

        NSNotificationCenter.defaultCenter().rac_addObserverForName(NSManagedObjectContextObjectsDidChangeNotification,
                object: NSManagedObjectContext.MR_defaultContext())
        .takeUntil(self.rac_willDeallocSignal())
        .subscribeNext {
            _ in
            self.fetchAllRecords()
        }

        MagicalRecord.saveWithBlock() { localContext in
            self.pupulateTestDataInContext(localContext)
        }

        self.fetchAllRecords()

    }

    func fetchAllRecords() {
        self.records.value = RPxFlightLogRecord.MR_findAllSortedBy("startTime", ascending: false) as! [RPxFlightLogRecord]
    }

    func pupulateTestDataInContext(localContext: NSManagedObjectContext) {
        RPxFlightLogRecord.MR_truncateAllInContext(localContext)
        let model = RPxRCModel.createSampleModelInContext(localContext)
        let battery = RPxBattery.createSampleBatteryInContext(localContext)
        battery.addModelsObject(model)
        var i = 7
        while --i > 0 {
            let record = RPxFlightLogRecord(managedObjectContext:localContext)
            record.battery = battery
            record.model = model
            record.startTime = NSDate()
            record.duration = 500.1234
        }
    }

    func doNothing() {
    }

    func deleteAllRecords() {
        RPxFlightLogRecord.MR_truncateAll()
    }
}
