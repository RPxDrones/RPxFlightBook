//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

class FlightBookRecord: Entity, Hashable {

    init(model: RCModel, battery: Battery, stopwatch: Stopwatch) {
        self.model = model
        self.battery = battery
        self.startTime = stopwatch.startTime.value!
        self.duration = stopwatch.timeElapsed.value
    }

    private(set) var id = ""
    var duration: NSTimeInterval
    var startTime: NSDate
    var battery: Battery
    var model: RCModel

    var hashValue: Int {
        return self.duration.hashValue ^
                self.startTime.hashValue ^
                self.battery.hashValue ^
                self.model.hashValue;
    }
}

func ==(lhs: FlightBookRecord, rhs: FlightBookRecord) -> Bool {
    return lhs.duration == rhs.duration &&
            lhs.startTime == rhs.startTime &&
            lhs.battery == rhs.battery &&
            lhs.model == rhs.model;
}
