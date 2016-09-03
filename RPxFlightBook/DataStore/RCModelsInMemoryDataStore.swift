//
// Created by Anton Matosov on 9/3/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa

class RCModelsInMemoryDataStore: RCModelsDataStore, EntityDataStore, InMemoryDataStore {
    var entries = MutableProperty([RCModel]())

    init () {
        fetchAllEntries()
    }

    func fetchAllEntries() {
        self.populateWithTestData()
    }

    func populateWithTestData() {
        self.entries.value = [RCModel(name: "Sample Model", image: ImageEntity(named: "CopterSample"))]

        self.assignIds()
    }
}
