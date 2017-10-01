//
// Created by Anton Matosov on 8/31/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveSwift
import Result

protocol EntityDataStoreProtocol {
    associatedtype EntityType

    func fetch(id: String) -> SignalProducer<EntityType, NoError>
    func fetch(offset: UInt, count: UInt) -> SignalProducer<[EntityType], NoError>

    func isOutdated(id: String) -> SignalProducer<Bool, NoError>
    func isOutdated(entry: EntityType) -> SignalProducer<Bool, NoError>

    func save(entry: EntityType) -> SignalProducer<EntityType, NoError>

    func delete(entry: EntityType) -> SignalProducer<Bool, NoError>
    func delete(id: String) -> SignalProducer<Bool, NoError>
}

extension EntityDataStoreProtocol where EntityType: Entity {
    func isOutdated(entry: EntityType) -> SignalProducer<Bool, NoError> {
        return self.isOutdated(id: entry.id)
    }

    func delete(entry: EntityType) -> SignalProducer<Bool, NoError> {
        return self.delete(id: entry.id)
    }
}

// Temporary workaround for limitation of the generic protocols which work only with associatedtype/self requirement
// which disallows usage of them as type placeholder
class EntityDataStore<T:Entity>: EntityDataStoreProtocol {
    typealias EntityType = T

    func fetch(id: String) -> SignalProducer<EntityType, NoError> {
        notImplemented()
    }

    func fetch(offset: UInt, count: UInt) -> SignalProducer<[EntityType], NoError> {
        notImplemented()
    }

    func isOutdated(id: String) -> SignalProducer<Bool, NoError> {
        notImplemented()
    }

    func isOutdated(entry: EntityType) -> SignalProducer<Bool, NoError> {
        notImplemented()
    }

    func save(entry: EntityType) -> SignalProducer<EntityType, NoError> {
        notImplemented()
    }

    func delete(entry: EntityType) -> SignalProducer<Bool, NoError> {
        notImplemented()
    }

    func delete(id: String) -> SignalProducer<Bool, NoError> {
        notImplemented()
    }
}
