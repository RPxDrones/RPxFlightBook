//
// Created by Anton Matosov on 8/10/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

protocol QuickSelectionItem {
    var image: UIImage? { get }
    var name: String { get }
}

struct QuickItem : QuickSelectionItem {
    var image: UIImage?
    var name: String

    init(name: String) {
        self.name = name
    }
}

class QuickSelectionPresenter {
    var items = [QuickItem(name: "Item 1"), QuickItem(name: "Item 2")]
}
