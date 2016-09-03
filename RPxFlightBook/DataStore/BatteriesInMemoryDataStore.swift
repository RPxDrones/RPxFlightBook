//
// Created by Anton Matosov on 9/3/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa

class BatteriesInMemoryDataStore: BatteriesDataStore, EntityDataStore, InMemoryDataStore {
    var entries = MutableProperty([Battery]())

    init () {
        fetchAllEntries()
    }

    func fetchAllEntries() {
        self.populateWithTestData()
    }

    func populateWithTestData() {
        self.entries.value = [Battery(name: "Sample battery", capacity: 2300, image: ImageEntity(named: "BatterySample"))]

        self.assignIds()
    }
}
