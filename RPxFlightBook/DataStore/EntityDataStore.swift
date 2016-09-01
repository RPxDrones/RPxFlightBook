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
    func saveEntry(record: EntityType) -> SignalProducer<Void, NoError>
//    func deleteEntry(record: EntityType) -> SignalProducer<Void, NoError>
}
