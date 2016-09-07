//
// Created by Anton Matosov on 9/3/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa

class BatteriesInMemoryDataStore: InMemoryDataStore<Battery> {

    override init () {
        super.init()
        populateWithTestData()
    }

    func populateWithTestData() {
        self.entries.value = [Battery(name: "Sample battery", capacity: 2300, image: ImageEntity(named: "BatterySample"))]

        self.assignIds()
    }
}
