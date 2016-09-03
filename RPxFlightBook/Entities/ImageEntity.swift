//
// Created by Anton Matosov on 9/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

enum ImageFormat {
    case png
    case jpeg
    case gif
}

struct ImageEntity: Entity, Hashable {
    private(set) var id = ""

    var format: ImageFormat
    var name: String
    var data: NSData?

    init(named: String) {
        format = .png
        name = named
    }

    var hashValue: Int {
        return self.id.hashValue ^ self.name.hashValue
    }
}

func ==(lhs: ImageEntity, rhs: ImageEntity) -> Bool {
    return lhs.id == rhs.id &&
            lhs.format == rhs.format &&
            lhs.name == rhs.name &&
            lhs.data == rhs.data
}

