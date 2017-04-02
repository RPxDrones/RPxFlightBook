//
// Created by Anton Matosov on 9/26/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import Foundation
import BlocksKit
import ReactiveCocoa
import Rex

internal struct Stopwatch {
    fileprivate(set) internal var startTime = MutableProperty<Date?>(nil)
    fileprivate(set) internal var timeElapsed = MutableProperty<TimeInterval>(0)
    fileprivate(set) internal var running = MutableProperty(false)

    fileprivate var timer: Timer? = nil
    fileprivate var lastUpdate: Date? = nil

    init () {}
    init (startTime: Date, timeElapsed: TimeInterval) {
        self.startTime.value = startTime
        self.timeElapsed.value = timeElapsed
    }

    mutating func startOrPause() {
        if (self.running.value) {
            self.pause();
        } else {
            self.start();
        }
    }

    mutating func start() {
        self.startTime.value = Date();
        self.lastUpdate = self.startTime.value;
        self.running.value = true;
        self.timer = Timer.bk_scheduleTimerWithTimeInterval(0.061, repeats:true ) { timer in
            self.updateTimer();
        };
    }

    mutating func updateTimer() {
        if let lastUpdate = self.lastUpdate {
            let currentDate = Date();
            self.timeElapsed.value += currentDate.timeIntervalSinceDate(lastUpdate);
            self.lastUpdate = currentDate;
        }
    }

    mutating func pause() {
        if let timer = self.timer {
            timer.invalidate()
            self.timer = nil
        }
        self.lastUpdate = nil
        self.running.value = false
    }

    mutating func reset() {
        self.timeElapsed.value = 0;
        if (self.running.value) {
            self.startTime.value = Date();
        } else {
            self.startTime.value = nil;
        }
    }

}
