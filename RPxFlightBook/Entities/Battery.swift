//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

class Battery: Entity, Hashable {

    init(name: String, capacity: Int, image: ImageEntity?) {
        self.name = name
        self.capacity = capacity
        self.image = image
    }

    private(set) var id = ""
    var name: String
    var image: ImageEntity?

    var capacity: Int
    var purchaseDate: NSDate?

    var hashValue: Int {
        return (self.image?.hashValue ?? 0) ^
                self.id.hashValue ^
                self.name.hashValue ^
                self.capacity ^
                (self.purchaseDate?.hashValue ?? 0)
    }
}

func ==(lhs: Battery, rhs: Battery) -> Bool {
    return lhs.image == rhs.image &&
            lhs.name == rhs.name &&
            lhs.capacity == rhs.capacity &&
            lhs.purchaseDate == rhs.purchaseDate
}
