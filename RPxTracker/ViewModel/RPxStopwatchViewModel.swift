import Foundation
import MagicalRecord
import ReactiveCocoa

class RPxStopwatchViewModel {
    var stopwatch = RPxStopwatch()

    typealias ButtonAction = Action<Void, Void, NoError>

    var currentTime = MutableProperty<String>(" ")
    var startPauseTitle = MutableProperty<String>(" ")
    var flightLog = MutableProperty<String>(" ")

    var hasDataToSave = MutableProperty(false)
    var running = MutableProperty(false)
    var stopped = MutableProperty(true)

    var rcModelViewModel: RPxRCModelViewModel?
    var batteryViewModel: RPxBatteryViewModel?

    init() {

        self.running <~ self.stopwatch.running
        self.stopped <~ self.stopwatch.stopped

        self.currentTime <~ self.stopwatch.timeElapsed.producer.map {
            return RPxFormatters.sharedInstance.formatDuration($0)
        }
    }

    func startOrPause() {
        if self.stopwatch.running.value {
            self.stopwatch.pause()
        } else {
            self.start()
        }
    }

    lazy var startAction: ButtonAction = {
        return ButtonAction(enabledIf: self.stopwatch.stopped) {
            _ in
            self.start()
            return SignalProducer.empty
        }
    }()

    func start() {
        self.stopwatch.start()
        self.hasDataToSave.value = true
    }

    lazy var pauseAction: ButtonAction = {
        return ButtonAction(enabledIf: self.stopwatch.running) {
            _ in
            self.stopwatch.pause()
            return SignalProducer.empty
        }
    }()

    lazy var resetAction: ButtonAction = {
        return ButtonAction {
            _ in
            self.reset()
            return SignalProducer.empty
        }
    }()

    func reset() {
        self.stopwatch.reset()
        if !self.stopwatch.running.value {
            self.hasDataToSave.value = false
        }
    }


    lazy var storeAction: ButtonAction = {
        return ButtonAction {
            _ in
            return SignalProducer {
                observer, disposable in

                self.stopwatch.pause()

                var stopwatch = self.stopwatch

                MagicalRecord.saveWithBlock() {
                    localContext in
                    let record = RPxFlightLogRecord(managedObjectContext: localContext)
                    record.setupWithModel(self.rcModelViewModel?.model, battery: self.batteryViewModel?.battery!, stopwatch: stopwatch)

                    self.stopwatch.reset()

                    sendNext(observer, Void())
                    sendCompleted(observer)
                }
            }
        }
    }()
}
