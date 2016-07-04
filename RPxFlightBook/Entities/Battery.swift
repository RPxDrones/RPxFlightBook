//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

class Battery: Entity, Hashable {

    init(name: String, capacity: Int, image: UIImage?) {
        self.name = name
        self.capacity = capacity
        self.image = image
    }

    var name: String
    var image: UIImage?

    var capacity: Int
    var purchaseDate: NSDate? = nil

    var models: Set<RCModel>?
    var logRecords: Set<FlightBookRecord>?

    var hashValue: Int {
        // Error: expression was too complex to be solved in reasonable time; consider breaking up the expression into distinct sub-expressions
        let hash1 = (self.image?.hashValue ?? 0) ^
                self.name.hashValue ^
                self.capacity

        let hash2 = (self.purchaseDate?.hashValue ?? 0) ^
                (self.models?.hashValue ?? 0) ^
                (self.logRecords?.hashValue ?? 0)

        return hash1 ^ hash2
    }
}

func ==(lhs: Battery, rhs: Battery) -> Bool {
    return lhs.image == rhs.image &&
            lhs.name == rhs.name &&
            lhs.capacity == rhs.capacity &&
            lhs.purchaseDate == rhs.purchaseDate &&
            lhs.models == rhs.models &&
            lhs.logRecords == rhs.logRecords;
}
