//
// Created by Anton Matosov on 9/3/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa

class ImagesInMemoryDataStore: ImagesDataStore, EntityDataStore, InMemoryDataStore {
    var entries = MutableProperty([ImageEntity]())

    init () {
        fetchAllEntries()
    }

    func fetchAllEntries() {
        self.populateWithTestData()
    }

    func populateWithTestData() {
        self.entries.value = [ImageEntity(named: "BatterySample"), ImageEntity(named: "CopterSample")]

        self.assignIds()
    }
}
