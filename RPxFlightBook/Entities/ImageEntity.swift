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
    init(data: NSData?, format: ImageFormat = .png) {
        self.name = ""
        self.data = data
        self.format = format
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

extension UIKit.UIImage {
    func asPngImageEntity() -> ImageEntity {
        return ImageEntity(data: UIImagePNGRepresentation(self), format: .png)
    }

    func asJpegImageEntity(withQuality quality: Float = 0.9) -> ImageEntity {
        return ImageEntity(data: UIImageJPEGRepresentation(self, CGFloat(quality)), format: .jpeg)
    }
}

extension ImageEntity {
    func asUIImage() -> UIKit.UIImage? {
        guard let data = self.data else {
            return nil
        }
        return UIKit.UIImage(data: data)
    }
}
