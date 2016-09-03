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
    var name: String?
    private var data: NSData?

    init(named: String) {
        format = .png
        name = named
    }
    init(data: NSData?, format: ImageFormat = .png) {
        self.data = data
        self.format = format
    }

    var hashValue: Int {
        return self.id.hashValue ^ (self.name?.hashValue ?? 0)
    }
}

func ==(lhs: ImageEntity, rhs: ImageEntity) -> Bool {
    return lhs.id == rhs.id &&
            lhs.format == rhs.format &&
            lhs.name == rhs.name &&
            lhs.data == rhs.data
}

extension UIKit.UIImage {
    convenience init?(image: ImageEntity) {
        guard let data = image.data else {
            return nil
        }
        self.init(data: data)
    }
}

extension ImageEntity {
    init(image: UIKit.UIImage, format: ImageFormat = .png, quality: Float = 0.9) {
        switch (format) {
        case .png, .gif:
            self.init(data: UIImagePNGRepresentation(image), format: .png)
        case .jpeg:
            self.init(data: UIImageJPEGRepresentation(image, CGFloat(quality)), format: .jpeg)
        }
    }
}
