//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import MagicalRecord
import ReactiveCocoa

class FlightLogCoreDataStore: FlightLogDataStore {

    var records = MutableProperty<[RPxFlightLogRecord]>([RPxFlightLogRecord]())

    init() {
        NSNotificationCenter.defaultCenter().addObserverForName(NSManagedObjectContextObjectsDidChangeNotification,
                object: NSManagedObjectContext.MR_defaultContext(),
                queue: nil) {
            [weak self]
            _ in

            if let this = self {
                this.fetchAllRecords()
            }
        }

        self.fetchAllRecords()
    }

    deinit {
        NSNotificationCenter.defaultCenter().removeObserver(self)
    }

    func fetchAllRecords() {
        self.records.value = RPxFlightLogRecord.MR_findAllSortedBy("startTime", ascending: false) as! [RPxFlightLogRecord]
    }

    func pupulateWithTestData() {
        MagicalRecord.saveWithBlock {
            localContext in

            self.deleteAllRecords()
            self.pupulateWithTestDataInContext(localContext)
        }
    }

    private func pupulateWithTestDataInContext(localContext: NSManagedObjectContext) {
        RPxFlightLogRecord.MR_truncateAllInContext(localContext)
        let model = RPxRCModel.createSampleModelInContext(localContext)
        let battery = RPxBattery.createSampleBatteryInContext(localContext)
        battery.addModelsObject(model)

        for _ in 0 ... 7 {
            let record = RPxFlightLogRecord(managedObjectContext: localContext)
            record.battery = battery
            record.model = model
            record.startTime = NSDate()
            record.duration = 500.1234
        }
    }

    func deleteAllRecords() {
        RPxFlightLogRecord.MR_truncateAll()
    }
}
