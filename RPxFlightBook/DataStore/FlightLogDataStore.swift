//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa
import Result

protocol FlightLogDataStore {

    var records: MutableProperty<[FlightLogRecord]> { get }

    func fetchAllRecords()

    func saveRecord(record: FlightLogRecord) -> SignalProducer<Void, NoError>

    func pupulateWithTestData()
}

extension FlightLogDataStore {

    func pupulateWithTestData() {
        let model = RCModel(name: "Sample Model", image: UIImage(named: "CopterSample"))
        let battery = Battery(name: "Sample battery", capacity: 2300, image: UIImage(named: "BatterySample"))

        var records = [FlightLogRecord]();
        for _ in 0 ... 7 {
            let record = FlightLogRecord(model: model, battery: battery, stopwatch: Stopwatch(startTime: NSDate(), timeElapsed: 500.1234))

            records.append(record)
        }
        self.records.value = records
    }

}

