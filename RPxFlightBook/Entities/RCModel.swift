//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

class RCModel: Entity, Hashable {
    init(name: String, image: UIImage?) {
        self.name = name
        self.image = image
    }

    var name: String
    var image: UIImage?

    var purchaseDate: NSDate?

    var batteries: Set<Battery>?
    var logRecords: Set<FlightBookRecord>?

    var hashValue: Int {
        return (self.image?.hashValue)! ^
                self.name.hashValue ^
                (self.purchaseDate?.hashValue)! ^
                (self.batteries?.hashValue ?? 0) ^
                (self.logRecords?.hashValue ?? 0)
    }
}

func ==(lhs: RCModel, rhs: RCModel) -> Bool {
    return lhs.image == rhs.image &&
            lhs.name == rhs.name &&
            lhs.purchaseDate == rhs.purchaseDate &&
            lhs.batteries == rhs.batteries &&
            lhs.logRecords == rhs.logRecords;
}
