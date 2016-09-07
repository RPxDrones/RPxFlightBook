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

    override func fetch(id id: String) -> Signal<EntityType, NoError> {
        return Signal {
            observer in

            if let index = UInt(id) where index < UInt(self.entries.value.count) {
                observer.sendNext(self.entries.value[Int(index)])
            }
            else {
//                observer.sendFailed(NSError())
            }

            observer.sendCompleted()

            return nil
        }
    }
    func fetch(offset offset: UInt, count: UInt) -> Signal<[EntityType], NoError>{
        return Signal {
            observer in

            let intOffset = Int(offset)
            if intOffset < self.entries.value.count {
                let lastIndex = max(intOffset + Int(count), self.entries.value.count)
                observer.sendNext(Array(self.entries.value[intOffset..<lastIndex]))
            }
            else {
//                observer.sendFailed(NSError())
            }

            observer.sendCompleted()

            return nil
        }
    }

    override func isOutdated(id id: String) -> Signal<Bool, NoError> {
        return Signal {
            observer in

            observer.sendNext(false)
            observer.sendCompleted()

            return nil
        }
    }

    override func save(var entry record: EntityType) -> Signal<EntityType, NoError> {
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

    override func delete(id id: String) -> Signal<Bool, NoError> {
        return Signal {
            observer in

            if let index = Int(id)
            where index < self.entries.value.count {
                self.entries.value.removeAtIndex(index)
                observer.sendNext(true)
            }
            else {
                observer.sendNext(false)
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
