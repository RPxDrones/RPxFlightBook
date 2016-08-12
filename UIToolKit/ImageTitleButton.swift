//
// Created by Anton Matosov on 8/12/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import StylingKit

class ImageTitleButton: ImageButton {

    enum Style {
        case new(styleClass:String)
        case select(styleClass:String)
        case picked(styleClass:String)
    }

    var style = Style.new(styleClass:"") {
        didSet {
            switch self.style {
            case let .new(styleClass):
                self.styleClass = styleClass
            case let .select(styleClass):
                self.styleClass = styleClass
            case let .picked(styleClass):
                self.styleClass = styleClass
            }
        }
    }
}
