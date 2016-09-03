//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

class RCModel: Entity, Hashable {
    init(name: String, image: ImageEntity?) {
        self.name = name
        self.image = image
    }

    private(set) var id = ""
    var name: String
    var image: ImageEntity?

    var purchaseDate: NSDate?

    var hashValue: Int {
        return self.id.hashValue ^
                (self.image?.hashValue)! ^
                self.name.hashValue ^
                (self.purchaseDate?.hashValue ?? 0)
    }
}

func ==(lhs: RCModel, rhs: RCModel) -> Bool {
    return lhs.id == rhs.id &&
            lhs.image == rhs.image &&
            lhs.name == rhs.name &&
            lhs.purchaseDate == rhs.purchaseDate
}
