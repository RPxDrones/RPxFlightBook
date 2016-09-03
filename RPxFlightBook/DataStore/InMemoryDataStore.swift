//
// Created by Anton Matosov on 8/31/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa
import Result

protocol InMemoryDataStore: EntityDataStore {
    func assignIds()
}

extension InMemoryDataStore where EntityType: Entity {

    func saveEntry(var record: EntityType) -> Signal<Void, NoError> {
        return Signal {
            observer in

            var newRecords = self.entries.value
            newRecords.append(record)
            record.id = newRecords.count.description
            self.entries.value = newRecords

            observer.sendNext()
            observer.sendCompleted()

            return nil
        }
    }

    func assignIds() {
        for var (index, entity) in self.entries.value.enumerate() {
            entity.id = index.description
        }
    }
}
