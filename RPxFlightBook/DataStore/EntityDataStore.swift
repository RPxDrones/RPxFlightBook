//
// Created by Anton Matosov on 8/31/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa
import Result

protocol EntityDataStoreProtocol {
    associatedtype EntityType

    func fetch(id id: String) -> SignalProducer<EntityType, NoError>
    func fetch(offset offset: UInt, count: UInt) -> SignalProducer<[EntityType], NoError>

    func isOutdated(id id: String) -> SignalProducer<Bool, NoError>
    func isOutdated(entry entry: EntityType) -> SignalProducer<Bool, NoError>

    func save(entry entry: EntityType) -> SignalProducer<EntityType, NoError>

    func delete(entry entry: EntityType) -> SignalProducer<Bool, NoError>
    func delete(id id: String) -> SignalProducer<Bool, NoError>
}

extension EntityDataStoreProtocol where EntityType: Entity {
    func isOutdated(entry entry: EntityType) -> SignalProducer<Bool, NoError> {
        return self.isOutdated(id: entry.id)
    }

    func delete(entry entry: EntityType) -> SignalProducer<Bool, NoError> {
        return self.delete(id: entry.id)
    }
}

// Temporary workaround for limitation of the generic protocols which work only with associatedtype/self requirement
// which disallows usage of them as type placeholder
class EntityDataStore<T:Entity>: EntityDataStoreProtocol {
    typealias EntityType = T

    func fetch(id id: String) -> SignalProducer<EntityType, NoError> {
        notImplemented()
    }

    func fetch(offset offset: UInt, count: UInt) -> SignalProducer<[EntityType], NoError> {
        notImplemented()
    }

    func isOutdated(id id: String) -> SignalProducer<Bool, NoError> {
        notImplemented()
    }

    func isOutdated(entry entry: EntityType) -> SignalProducer<Bool, NoError> {
        notImplemented()
    }

    func save(entry entry: EntityType) -> SignalProducer<EntityType, NoError> {
        notImplemented()
    }

    func delete(entry entry: EntityType) -> SignalProducer<Bool, NoError> {
        notImplemented()
    }

    func delete(id id: String) -> SignalProducer<Bool, NoError> {
        notImplemented()
    }
}
