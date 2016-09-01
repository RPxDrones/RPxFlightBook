//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa
import Result

protocol FlightBookDataStore {

    var entries: MutableProperty<[FlightBookRecord]> { get }
    func saveEntry(record: FlightBookRecord) -> SignalProducer<Void, NoError>

    func fetchAllEntries()

    func populateWithTestData()
}
