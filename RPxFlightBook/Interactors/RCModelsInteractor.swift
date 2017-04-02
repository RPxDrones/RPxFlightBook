//
// Created by Anton Matosov on 9/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

class RCModelsInteractor {

    func newModel(_ name: String) -> RCModel {
        return RCModel(name: name , image: nil)
    }
}
