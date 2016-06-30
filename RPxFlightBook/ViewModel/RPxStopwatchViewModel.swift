import Foundation
import MagicalRecord
import ReactiveCocoa
import Result

class RPxStopwatchViewModel {
    var stopwatch = RPxStopwatch()

    typealias ButtonAction = Action<Void, Void, NoError>

    var currentTime = MutableProperty<String>("")
    var pauseResumeTitle = MutableProperty<String>("")
    var flightLog = MutableProperty<String>("")

    var hasDataToSave = MutableProperty(false)
    var running = MutableProperty(false)
    var stopped = MutableProperty(true)

    var rcModelViewModel: RPxRCModelViewModel?
    var batteryViewModel: RPxBatteryViewModel?

    init() {

        self.running <~ self.stopwatch.running
        self.stopped <~ self.stopwatch.stopped

        self.pauseResumeTitle <~ self.running.producer.map {
//            $0 ? "\u{23F8}" : "\u{25B6}"
            $0 ? "Pause" : "Resume"
        }

        self.currentTime <~ self.stopwatch.timeElapsed.producer.map {
            return RPxFormatters.sharedInstance.formatDuration($0)
        }
    }

    func pauseOrResume() {
        if self.stopwatch.running.value {
            self.stopwatch.pause()
        } else {
            self.stopwatch.start()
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

    lazy var pauseOrResumeAction: ButtonAction = {
        return ButtonAction {
            _ in
            self.pauseOrResume()
            return SignalProducer.empty
        }
    }()

    lazy var resetAction: ButtonAction = {
        return ButtonAction(enabledIf: self.hasDataToSave) {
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

                    dispatch_async(dispatch_get_main_queue()) {
                        self.reset()

                        observer.sendNext()
                        observer.sendCompleted()
                    }
                }
            }
        }
    }()
}
