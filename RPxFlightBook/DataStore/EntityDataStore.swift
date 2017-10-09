//
// Created by Anton Matosov on 8/31/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveSwift
import Result

protocol EntityDataStoreProtocol {
    associatedtype EntityType

    typealias ErrorType = NoError
    typealias BoolProducer = SignalProducer<Bool, ErrorType>
    typealias SingleEntityProducer = SignalProducer<EntityType, ErrorType>

    typealias EntityAnyCollection = AnyCollection<EntityType>
    typealias MultiEntityProducer = SignalProducer<EntityAnyCollection, ErrorType>


    func fetch(id: String) -> SingleEntityProducer
    /// Fetch properties matching condition
    func fetch(matching condition: String, offset: UInt, count: UInt) -> MultiEntityProducer

    func isOutdated(id: String) -> BoolProducer
    func isOutdated(entry: EntityType) -> BoolProducer

    func save(entry: EntityType) -> SingleEntityProducer

    func delete(entry: EntityType) -> BoolProducer
    func delete(id: String) -> BoolProducer
    func deleteAll() -> BoolProducer
}

extension EntityDataStoreProtocol where EntityType: Entity {
    func isOutdated(entry: EntityType) -> BoolProducer {
        return self.isOutdated(id: entry.id)
    }

    func delete(entry: EntityType) -> BoolProducer {
        return self.delete(id: entry.id)
    }
}


public struct AnyDataStore<T>: EntityDataStoreProtocol {
    typealias EntityType = T

    private let _fetch_id: (String) -> SingleEntityProducer
    private let _fetch_range: (String, UInt, UInt) -> MultiEntityProducer

    private let _isOutdated_id: (String) -> BoolProducer
    private let _isOutdated_entity: (EntityType) -> BoolProducer

    private let _save: (EntityType) -> SingleEntityProducer

    private let _delete: (EntityType) -> BoolProducer
    private let _delete_id: (String) -> BoolProducer
    private let _deleteAll: () -> BoolProducer

    init<DS:EntityDataStoreProtocol>(_ base: DS) where DS.EntityType == EntityType {
        _fetch_id = base.fetch
        _fetch_range = base.fetch
        _isOutdated_id = base.isOutdated
        _isOutdated_entity = base.isOutdated
        _save = base.save
        _delete = base.delete
        _delete_id = base.delete
        _deleteAll = base.deleteAll
    }

    /// Creates an `AnyDataStore` having the same underlying entity as `other`.
    ///
    /// - Complexity: O(1)
    public init(_ other: AnyDataStore<AnyDataStore.EntityType>)
    {
        _fetch_id = other._fetch_id
        _fetch_range = other._fetch_range
        _isOutdated_id = other._isOutdated_id
        _isOutdated_entity = other._isOutdated_entity
        _save = other._save
        _delete = other._delete
        _delete_id = other._delete_id
        _deleteAll = other._deleteAll
    }

    func fetch(id: String) -> SingleEntityProducer {
        return _fetch_id(id)
    }

    func fetch(matching condition: String, offset: UInt, count: UInt) -> MultiEntityProducer {
        return _fetch_range(condition, offset, count)
    }

    func isOutdated(id: String) -> BoolProducer {
        return _isOutdated_id(id)
    }

    func isOutdated(entry: EntityType) -> BoolProducer {
        return _isOutdated_entity(entry)
    }

    func save(entry: EntityType) -> SingleEntityProducer {
        return _save(entry)
    }

    func delete(entry: EntityType) -> BoolProducer {
        return _delete(entry)
    }

    func delete(id: String) -> BoolProducer {
        return _delete_id(id)
    }

    func deleteAll() -> BoolProducer {
        return _deleteAll()
    }
}

// Temporary workaround for limitation of the generic protocols which work only with associatedtype/self requirement
// which disallows usage of them as type placeholder
class EntityDataStore<T:Entity>: EntityDataStoreProtocol {
    typealias EntityType = T

    func fetch(id: String) -> SingleEntityProducer {
        notImplemented()
    }

    func fetch(matching condition: String, offset: UInt, count: UInt) -> MultiEntityProducer {
        notImplemented()
    }

    func isOutdated(id: String) -> BoolProducer {
        notImplemented()
    }

    func isOutdated(entry: EntityType) -> BoolProducer {
        notImplemented()
    }

    func save(entry: EntityType) -> SingleEntityProducer {
        notImplemented()
    }

    func delete(entry: EntityType) -> BoolProducer {
        notImplemented()
    }

    func delete(id: String) -> BoolProducer {
        notImplemented()
    }
    func deleteAll() -> BoolProducer {
        fatalError("deleteAll() has not been implemented")
    }
}
