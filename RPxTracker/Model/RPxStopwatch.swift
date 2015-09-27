//
// Created by Anton Matosov [CTR] on 9/26/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import Foundation
import BlocksKit

internal struct RPxStopwatch {
    private(set) internal var startTime: NSDate? = nil
    private(set) internal var timeElapsed = NSTimeInterval()
    private(set) internal var running = false

    private var timer: NSTimer? = nil
    private var lastUpdate: NSDate? = nil

    mutating func startOrPause() {
        if (self.running) {
            self.pause();
        } else {
            self.start();
        }
    }

    mutating func start() {
        self.startTime = NSDate();
        self.lastUpdate = self.startTime;
        self.running = true;
        self.timer = NSTimer.bk_scheduleTimerWithTimeInterval(0.061, repeats:true ) { timer in
            self.updateTimer();
        };
    }

    mutating func updateTimer() {
        if let lastUpdate = self.lastUpdate {
            let currentDate = NSDate();
            self.timeElapsed += currentDate.timeIntervalSinceDate(lastUpdate);
            self.lastUpdate = currentDate;
        }
    }

    mutating func pause() {
        if let timer = self.timer {
            timer.invalidate()
            self.timer = nil
        }
        self.lastUpdate = nil
        self.running = false
    }

    mutating func reset() {
        self.timeElapsed = 0;
        if (self.running) {
            self.startTime = NSDate();
        } else {
            self.startTime = nil;
        }
    }

}
