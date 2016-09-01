//
// Created by Anton Matosov on 8/31/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa
import Result

protocol EntityDataStore {

    func fetchAllRecords()

    var records: MutableProperty<[Entity]> { get }
    func saveRecord(record: Entity) -> SignalProducer<Void, NoError>

    func populateWithTestData()
}
