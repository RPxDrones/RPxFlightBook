//
// Created by Anton Matosov on 8/10/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

protocol QuickSelectionItem {
    var image: UIImage { get }
    var name: String { get }
}

class QuickSelectionPresenter {
    var items = [QuickSelectionItem]()
}
