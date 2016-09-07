//
// Created by Anton Matosov on 7/3/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

import ReactiveCocoa
import Result


class FlightBookInMemoryDataStore: InMemoryDataStore<FlightBookRecord> {
    override init () {
        super.init()

        self.populateWithTestData()
    }

    func populateWithTestData() {
        let model = RCModel(name: "Sample Model", image: ImageEntity(named: "CopterSample"))
        let battery = Battery(name: "Sample battery", capacity: 2300, image: ImageEntity(named: "BatterySample"))

        var records = [FlightBookRecord]()
        for id in 0 ... 7 {
            let record = FlightBookRecord(model: model, battery: battery, stopwatch: Stopwatch(startTime: NSDate(), timeElapsed: 500.1234))

//            record.id = id.description
            records.append(record)
        }

        self.entries.value = records
    }
}
