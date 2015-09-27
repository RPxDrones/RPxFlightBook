import Foundation
import MagicalRecord
import ReactiveCocoa

class RPxStopwatchViewModel {
    var stopwatch = RPxStopwatch()

    var currentTime = MutableProperty<String>(" ")
    var startPauseTitle = MutableProperty<String>(" ")
    var flightLog = MutableProperty<String>(" ")

    var hasDataToSave = false

    var rcModelViewModel: RPxRCModelViewModel?
    var batteryViewModel: RPxBatteryViewModel?

    init ()
    {

        self.startPauseTitle <~ self.stopwatch.running.producer.map {
            $0 ? "Pause" : "Start"
        }

        self.currentTime <~ self.stopwatch.timeElapsed.producer.map {
            return RPxFormatters.sharedInstance.formatDuration($0)
        }
    }


    func startOrPause() {
        if self.stopwatch.running.value {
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
        if !self.stopwatch.running.value {
            self.hasDataToSave = false
        }
    }

    func store() {
        var stopwatch = self.stopwatch
        stopwatch.pause();

        MagicalRecord.saveWithBlock() { localContext in
            let record = RPxFlightLogRecord(managedObjectContext:localContext)
            record.setupWithModel(self.rcModelViewModel?.model, battery: self.batteryViewModel?.battery!, stopwatch: stopwatch)
        }
    }
}
