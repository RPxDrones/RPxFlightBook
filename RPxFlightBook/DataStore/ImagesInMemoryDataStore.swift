//
// Created by Anton Matosov on 9/3/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveCocoa

class ImagesInMemoryDataStore: InMemoryDataStore<ImageEntity> {

    override init () {
        super.init()
        populateWithTestData()
    }

    func populateWithTestData() {
        self.entries.value = [ImageEntity(named: "BatterySample"), ImageEntity(named: "CopterSample")]

        self.assignIds()
    }
}
