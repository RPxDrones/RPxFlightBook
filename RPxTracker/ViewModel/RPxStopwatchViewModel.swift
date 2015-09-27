import Foundation
import MagicalRecord


class RPxStopwatchViewModel {
    var stopwatch = RPxStopwatch()

    var currentTime: String?

    var startPauseTitle: String?

    var flightLog: String?

    var hasDataToSave = false

    var rcModelViewModel: RPxRCModelViewModel?
    var batteryViewModel: RPxBatteryViewModel?

    func startOrPause() {
        if self.stopwatch.running {
            self.pause()
        } else {
            self.start()
        }
    }

    func start() {
        self.stopwatch.start()
        self.hasDataToSave = true
    }

    func pause() {
        self.stopwatch.pause()
    }

    func reset() {
        self.stopwatch.reset()
        if !self.stopwatch.running {
            self.hasDataToSave = false
        }
    }

    func store() {
        var stopwatch = self.stopwatch
        stopwatch.pause();

        MagicalRecord.saveWithBlock() { localContext in
            var record = RPxFlightLogRecord(managedObjectContext:localContext)
            record.setupWithModel(self.rcModelViewModel?.model, battery: self.batteryViewModel?.battery!, stopwatch: stopwatch)
        }
    }
}
