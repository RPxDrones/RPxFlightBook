//
// Created by Anton Matosov on 8/31/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa
import Result

protocol InMemoryDataStore: EntityDataStore {
}

extension InMemoryDataStore {

    func saveEntry(record: EntityType) -> Signal<Void, NoError> {
        return Signal {
            observer in

            var newRecords = self.entries.value
            newRecords.insert(record, atIndex:0)
            self.entries.value = newRecords

            observer.sendNext()
            observer.sendCompleted()

            return nil
        }
    }
}
