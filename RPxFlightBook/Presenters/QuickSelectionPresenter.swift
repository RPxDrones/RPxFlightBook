//
// Created by Anton Matosov on 8/10/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation
import ReactiveSwift

protocol QuickSelectionItem {
    var image: UIImage? { get }
    var name: String { get }
}

struct QuickItem: QuickSelectionItem {
    var image: UIImage?
    var name: String

    init(name: String) {
        self.name = name
    }
}

class QuickSelectionPresenter {
    let items = MutableProperty<[QuickSelectionItem]>([])
    let selectedIndex = MutableProperty<Int>(-1)

    init() {
        addNewItem()
        addNewItem()
    }

    func addNewItem() {
        var newItems = items.value
        newItems.append(QuickItem(name: "Item \(newItems.count + 1)"))
        items.value = newItems
    }

    func selectedItem(atIndex index: Int) {
        self.selectedIndex.value = index
    }
}
