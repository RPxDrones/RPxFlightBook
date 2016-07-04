//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import MagicalRecord
import ReactiveCocoa
import Result

class FlightBookCoreDataStore: FlightBookDataStore {

    var records = MutableProperty([FlightBookRecord]())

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
        let flightRecordsData = RPxFlightLogRecord.MR_findAllSortedBy("startTime", ascending: false) as! [RPxFlightLogRecord]

        var result = [FlightBookRecord]()
        for record in flightRecordsData {

            let model = RCModel(name: record.model!.name!, image: record.model!.image)
            let battery = Battery(name: record.battery!.name!, capacity: record.battery!.capacity!.integerValue, image: record.battery!.image)
            let logRecord = FlightBookRecord(model: model,
                    battery: battery,
                    stopwatch: Stopwatch(startTime: record.startTime!, timeElapsed: record.duration!.doubleValue));

            logRecord.startTime = record.startTime!;
            logRecord.duration = record.duration!.doubleValue;


            result.append(logRecord)
        }
    }

    func saveRecord(record: FlightBookRecord) -> SignalProducer<Void, NoError> {

        return SignalProducer {
            observer, disposable in

            MagicalRecord.saveWithBlock() {
                localContext in
                let rpxRecord = RPxFlightLogRecord(managedObjectContext: localContext)
                rpxRecord.setup(withRecord: record)

                dispatch_async(dispatch_get_main_queue()) {
                    observer.sendNext()
                    observer.sendCompleted()
                }
            }
        }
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
