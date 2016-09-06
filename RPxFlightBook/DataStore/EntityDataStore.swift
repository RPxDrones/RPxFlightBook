//
// Created by Anton Matosov on 8/31/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa
import Result

protocol EntityDataStore {
    associatedtype EntityType

    var entries: MutableProperty<[EntityType]> { get }

    func fetch(id id: String) -> Signal<EntityType, NoError>

    func isOutdated(id id: String) -> Signal<Bool, NoError>

    func isOutdated(entry entry: EntityType) -> Signal<Bool, NoError>

    func save(entry entry: EntityType) -> Signal<EntityType, NoError>

    func delete(entry entry: EntityType) -> Signal<Bool, NoError>

    func delete(id id: String) -> Signal<Bool, NoError>
}

extension EntityDataStore where EntityType: Entity {

    func isOutdated(entry entry: EntityType) -> Signal<Bool, NoError> {
        return self.isOutdated(id: entry.id)
    }

    func delete(entry entry: EntityType) -> Signal<Bool, NoError> {
        return self.delete(id: entry.id)
    }
}

class EntityDataStoreClass<T:Entity>: EntityDataStore {
    typealias EntityType = T

    var entries = MutableProperty<[EntityType]>([EntityType]())

    func fetch(id id: String) -> Signal<EntityType, NoError> {
        return Signal {
            _ in
            return nil
        }
    }

    func isOutdated(id id: String) -> Signal<Bool, NoError> {
        return Signal {
            _ in
            return nil
        }
    }

    func isOutdated(entry entry: EntityType) -> Signal<Bool, NoError> {
        return Signal {
            _ in
            return nil
        }
    }

    func save(entry entry: EntityType) -> Signal<EntityType, NoError> {
        return Signal {
            _ in
            return nil
        }
    }

    func delete(entry entry: EntityType) -> Signal<Bool, NoError> {
        return Signal {
            _ in
            return nil
        }
    }

    func delete(id id: String) -> Signal<Bool, NoError> {
        return Signal {
            _ in
            return nil
        }
    }
}
