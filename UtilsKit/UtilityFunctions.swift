//
// Created by Anton Matosov on 9/7/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

public func notImplemented(_ file: StaticString = #file, line: UInt = #line) -> Never {
    fatalError("Not implemented", file:file, line:line)
}

postfix operator --> {}
