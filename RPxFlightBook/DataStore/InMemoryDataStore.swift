//
// Created by Anton Matosov on 8/31/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa
import Result

//protocol InMemoryDataStore: EntityDataStore {
//    var entries = MutableProperty([EntityType]())
//
//    func assignIds()
//}

class InMemoryDataStore<T:Entity>: EntityDataStore<T> {
    var entries = MutableProperty([T]())

    override func fetch(id: String) -> SignalProducer<EntityType, NoError> {
        return SignalProducer {
            observer, _ in

            if let index = UInt(id) where index < UInt(self.entries.value.count) {
                observer.sendNext(self.entries.value[Int(index)])
            } else {
//                observer.sendFailed(NSError())
            }

            observer.sendCompleted()
        }
    }

    override func fetch(offset: UInt, count: UInt) -> SignalProducer<[EntityType], NoError> {
        return SignalProducer {
            observer, _ in

            let intOffset = Int(offset)
            if intOffset < self.entries.value.count {
                let lastIndex = min(intOffset + Int(count), self.entries.value.count)
                observer.sendNext(Array(self.entries.value[intOffset ..< lastIndex]))
            } else {
//                observer.sendFailed(NSError())
            }

            observer.sendCompleted()
        }
    }

    override func isOutdated(id: String) -> SignalProducer<Bool, NoError> {
        return SignalProducer {
            observer, _ in

            observer.sendNext(false)
            observer.sendCompleted()
        }
    }

    override func save(entry record: EntityType) -> SignalProducer<EntityType, NoError> {
        var record = record
        return SignalProducer {
            observer, _ in

            var newRecords = self.entries.value
            newRecords.append(record)
            record.id = newRecords.count.description
            self.entries.value = newRecords

            observer.sendNext(record)
            observer.sendCompleted()
        }
    }

    override func delete(id: String) -> SignalProducer<Bool, NoError> {
        return SignalProducer {
            observer, _ in

            if let index = Int(id)
            where index < self.entries.value.count {
                self.entries.value.removeAtIndex(index)
                observer.sendNext(true)
            } else {
                observer.sendNext(false)
            }

            observer.sendCompleted()
        }
    }

    func assignIds() {
        for var (index, entity) in self.entries.value.enumerate() {
            entity.id = index.description
        }
    }
}
