//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa
import Result

protocol FlightBookDataStore {

    var entries: MutableProperty<[FlightBookRecord]> { get }
    func save(entry entry: FlightBookRecord) -> Signal<FlightBookRecord, NoError>

    func fetchAllEntries()
    func populateWithTestData()
}

protocol RCModelsDataStore {

    var entries: MutableProperty<[RCModel]> { get }
    func save(entry entry: RCModel) -> Signal<RCModel, NoError>

    func fetchAllEntries()
    func populateWithTestData()
}

protocol BatteriesDataStore {

    var entries: MutableProperty<[Battery]> { get }
    func save(entry entry: Battery) -> Signal<Battery, NoError>

    func fetchAllEntries()
    func populateWithTestData()
}

protocol ImagesDataStore {

    var entries: MutableProperty<[ImageEntity]> { get }
    func save(entry entry: ImageEntity) -> Signal<ImageEntity, NoError>

    func fetchAllEntries()
    func populateWithTestData()
}
