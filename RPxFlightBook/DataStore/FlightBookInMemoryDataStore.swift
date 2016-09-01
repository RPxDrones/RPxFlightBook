//
// Created by Anton Matosov on 7/3/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

import ReactiveCocoa
import Result

class FlightBookInMemoryDataStore: FlightBookDataStore {
    var records = MutableProperty([Entity]())

    init () {
        fetchAllRecords()
    }

    func fetchAllRecords() {
        self.populateWithTestData()
    }

    func saveRecord(record: Entity) -> SignalProducer<Void, NoError> {

        return SignalProducer {
            observer, _ in

            var newRecords = self.records.value
            newRecords.insert(record, atIndex:0)
            self.records.value = newRecords

            observer.sendNext()
            observer.sendCompleted()
        }

    }

    func populateWithTestData() {
        let model = RCModel(name: "Sample Model", image: UIImage(named: "CopterSample"))
        let battery = Battery(name: "Sample battery", capacity: 2300, image: UIImage(named: "BatterySample"))

        var records = [Entity]()
        for _ in 0 ... 7 {
            let record = FlightBookRecord(model: model, battery: battery, stopwatch: Stopwatch(startTime: NSDate(), timeElapsed: 500.1234))

            records.append(record)
        }
        self.records.value = records
    }
}

