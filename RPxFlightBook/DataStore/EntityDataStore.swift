//
// Created by Anton Matosov on 8/31/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa
import Result

protocol EntityDataStoreProtocol {
    associatedtype EntityType

    func fetch(id id: String) -> Signal<EntityType, NoError>
    func fetch(offset offset: Int, count: Int) -> Signal<[EntityType], NoError>

    func isOutdated(id id: String) -> Signal<Bool, NoError>
    func isOutdated(entry entry: EntityType) -> Signal<Bool, NoError>

    func save(entry entry: EntityType) -> Signal<EntityType, NoError>

    func delete(entry entry: EntityType) -> Signal<Bool, NoError>
    func delete(id id: String) -> Signal<Bool, NoError>
}

extension EntityDataStoreProtocol where EntityType: Entity {
    func isOutdated(entry entry: EntityType) -> Signal<Bool, NoError> {
        return self.isOutdated(id: entry.id)
    }

    func delete(entry entry: EntityType) -> Signal<Bool, NoError> {
        return self.delete(id: entry.id)
    }
}

// Temporary workaround for limitation of the generic protocols which work only with associatedtype/self requirement
// which disallows usage of them as type placeholder
class EntityDataStore<T:Entity>: EntityDataStoreProtocol {
    typealias EntityType = T

    func fetch(id id: String) -> Signal<EntityType, NoError> {
        notImplemented()
    }

    func fetch(offset offset: Int, count: Int) -> Signal<[EntityType], NoError> {
        notImplemented()
    }

    func isOutdated(id id: String) -> Signal<Bool, NoError> {
        notImplemented()
    }

    func isOutdated(entry entry: EntityType) -> Signal<Bool, NoError> {
        notImplemented()
    }

    func save(entry entry: EntityType) -> Signal<EntityType, NoError> {
        notImplemented()
    }

    func delete(entry entry: EntityType) -> Signal<Bool, NoError> {
        notImplemented()
    }

    func delete(id id: String) -> Signal<Bool, NoError> {
        notImplemented()
    }
}
