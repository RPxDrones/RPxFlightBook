//
// Created by Anton Matosov on 7/3/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

import ReactiveCocoa
import Result

class FlightBookInMemoryDataStore: FlightBookDataStore, EntityDataStore {
    var entries = MutableProperty([FlightBookRecord]())

    init () {
        fetchAllEntries()
    }

    func fetchAllEntries() {
        self.populateWithTestData()
    }

    func saveEntry(record: FlightBookRecord) -> SignalProducer<Void, NoError> {

        return SignalProducer {
            observer, _ in

            var newRecords = self.entries.value
            newRecords.insert(record, atIndex:0)
            self.entries.value = newRecords

            observer.sendNext()
            observer.sendCompleted()
        }

    }

    func populateWithTestData() {
        let model = RCModel(name: "Sample Model", image: UIImage(named: "CopterSample"))
        let battery = Battery(name: "Sample battery", capacity: 2300, image: UIImage(named: "BatterySample"))

        var records = [FlightBookRecord]()
        for _ in 0 ... 7 {
            let record = FlightBookRecord(model: model, battery: battery, stopwatch: Stopwatch(startTime: NSDate(), timeElapsed: 500.1234))

            records.append(record)
        }
        self.entries.value = records
    }
}
