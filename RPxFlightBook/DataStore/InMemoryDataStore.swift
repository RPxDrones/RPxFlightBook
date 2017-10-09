//
// Created by Anton Matosov on 8/31/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveSwift
import Result

//protocol InMemoryDataStore: EntityDataStore {
//    var entries = MutableProperty([EntityType]())
//
//    func assignIds()
//}

class InMemoryDataStore<T:Entity>: EntityDataStore<T> {
    typealias Base = EntityDataStore<T>
    var entries = MutableProperty([T]())

    override func fetch(id: String) -> SingleEntityProducer {
        return SignalProducer {
            observer, _ in

            if let index = UInt(id), index < UInt(self.entries.value.count) {
                observer.send(value: self.entries.value[Int(index)])
            } else {
//                observer.sendFailed(NSError())
            }

            observer.sendCompleted()
        }
    }

    override func fetch(matching condition: String, offset: UInt, count: UInt) -> MultiEntityProducer {
        return SignalProducer {
            observer, _ in

            let intOffset = Int(offset)
            if intOffset < self.entries.value.count {
                let lastIndex = min(intOffset + Int(count), self.entries.value.count)
                observer.send(value: Base.EntityAnyCollection(self.entries.value[intOffset ..< lastIndex]))
            } else {
//                observer.sendFailed(NSError())
            }

            observer.sendCompleted()
        }
    }

    override func isOutdated(id: String) -> BoolProducer {
        return SignalProducer {
            observer, _ in

            observer.send(value: false)
            observer.sendCompleted()
        }
    }

    override func save(entry record: EntityType) -> SingleEntityProducer {
        var record = record
        return SignalProducer {
            observer, _ in

            var newRecords = self.entries.value
            newRecords.append(record)
            record.id = newRecords.count.description
            self.entries.value = newRecords

            observer.send(value: record)
            observer.sendCompleted()
        }
    }

    override func delete(id: String) -> BoolProducer {
        return SignalProducer {
            observer, _ in

            if let index = Int(id), index < self.entries.value.count {
                self.entries.value.remove(at: index)
                observer.send(value: true)
            } else {
                observer.send(value: false)
            }

            observer.sendCompleted()
        }
    }

    func assignIds() {
        for var (index, entity) in self.entries.value.enumerated() {
            entity.id = index.description
        }
    }
}
