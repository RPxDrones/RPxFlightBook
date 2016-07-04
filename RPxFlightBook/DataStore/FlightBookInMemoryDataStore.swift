//
// Created by Anton Matosov on 7/3/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

import ReactiveCocoa
import Result

class FlightBookInMemoryDataStore: FlightBookDataStore {
    var records = MutableProperty([FlightBookRecord]())

    init () {
        fetchAllRecords()
    }

    func fetchAllRecords() {
        self.pupulateWithTestData()
    }

    func saveRecord(record: FlightBookRecord) -> SignalProducer<Void, NoError> {

        return SignalProducer {
            observer, _ in

            var newRecords = self.records.value
            newRecords.insert(record, atIndex:0)
            self.records.value = newRecords

            observer.sendNext()
            observer.sendCompleted()
        }

    }
}

