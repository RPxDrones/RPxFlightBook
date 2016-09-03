//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa
import Result

protocol FlightBookDataStore {

    var entries: MutableProperty<[FlightBookRecord]> { get }
    func saveEntry(record: FlightBookRecord) -> Signal<Void, NoError>

    func fetchAllEntries()
    func populateWithTestData()
}

protocol RCModelsDataStore {

    var entries: MutableProperty<[RCModel]> { get }
    func saveEntry(record: RCModel) -> Signal<Void, NoError>

    func fetchAllEntries()
    func populateWithTestData()
}

protocol BatteriesDataStore {

    var entries: MutableProperty<[Battery]> { get }
    func saveEntry(record: Battery) -> Signal<Void, NoError>

    func fetchAllEntries()
    func populateWithTestData()
}

protocol ImagesDataStore {

    var entries: MutableProperty<[ImageEntity]> { get }
    func saveEntry(record: ImageEntity) -> Signal<Void, NoError>

    func fetchAllEntries()
    func populateWithTestData()
}
