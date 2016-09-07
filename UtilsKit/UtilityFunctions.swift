//
// Created by Anton Matosov on 9/7/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

@noreturn public func notImplemented(file: StaticString = #file, line: UInt = #line){
    fatalError("Not implemented", file:file, line:line)
}

postfix operator --> {}
