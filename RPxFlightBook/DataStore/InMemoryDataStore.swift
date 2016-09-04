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

    func fetch(id id: String) -> Signal<EntityType, NoError> {
        return Signal {
            observer in

            if let index = Int(id) where index < self.entries.value.count {
                observer.sendNext(self.entries.value[index])
            }
            else {
//                observer.sendFailed(NSError())
            }

            observer.sendCompleted()

            return nil
        }
    }

    func isOutdated(id id: String) -> Signal<Bool, NoError> {
        return Signal {
            observer in

            observer.sendNext(false)
            observer.sendCompleted()

            return nil
        }
    }

    func save(var entry record: EntityType) -> Signal<EntityType, NoError> {
        return Signal {
            observer in

            var newRecords = self.entries.value
            newRecords.append(record)
            record.id = newRecords.count.description
            self.entries.value = newRecords

            observer.sendNext(record)
            observer.sendCompleted()

            return nil
        }
    }

    func delete(id id: String) -> Signal<Void, NoError> {
        return Signal {
            observer in

            if let index = Int(id)
            where index < self.entries.value.count {
                self.entries.value.removeAtIndex(index)
                observer.sendNext()
            }
            else {
//                observer.sendFailed(NoError)
            }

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
