//
// Created by Anton Matosov on 9/26/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import Foundation
import BlocksKit
import ReactiveCocoa

internal struct Stopwatch {
    private(set) internal var startTime = MutableProperty<NSDate?>(nil)
    private(set) internal var timeElapsed = MutableProperty<NSTimeInterval>(0)
    private(set) internal var running = MutableProperty(false)
    internal var stopped : MutableProperty<Bool> {
        let result = MutableProperty(true)
        result <~ self.running.producer.map { !$0 }
        return result
    }

    private var timer: NSTimer? = nil
    private var lastUpdate: NSDate? = nil

    init () {}
    init (startTime: NSDate, timeElapsed: NSTimeInterval) {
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
        self.startTime.value = NSDate();
        self.lastUpdate = self.startTime.value;
        self.running.value = true;
        self.timer = NSTimer.bk_scheduleTimerWithTimeInterval(0.061, repeats:true ) { timer in
            self.updateTimer();
        };
    }

    mutating func updateTimer() {
        if let lastUpdate = self.lastUpdate {
            let currentDate = NSDate();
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
            self.startTime.value = NSDate();
        } else {
            self.startTime.value = nil;
        }
    }

}
