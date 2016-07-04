import Foundation
import MagicalRecord
import ReactiveCocoa
import Result

class FlightTrackerViewModel {
    var stopwatch = Stopwatch()

    typealias ButtonAction = Action<Void, Void, NoError>

    var currentTime = MutableProperty<String>("")
    var pauseResumeTitle = MutableProperty<String>("")
    var flightLog = MutableProperty<String>("")

    var hasDataToSave = MutableProperty(false)
    var running = MutableProperty(false)
    var stopped = MutableProperty(true)

    var rcModelViewModel: RCModelViewModel?
    var batteryViewModel: BatteryViewModel?

    init() {

        self.running <~ self.stopwatch.running
        self.stopped <~ self.stopwatch.stopped

        self.pauseResumeTitle <~ self.running.producer.map {
//            $0 ? "\u{23F8}" : "\u{25B6}"
            $0 ? "Pause" : "Resume"
        }

        self.currentTime <~ self.stopwatch.timeElapsed.producer.map {
            return Formatters.sharedInstance.formatDuration($0)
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

            self.stopwatch.pause()
            var stopwatch = self.stopwatch

            let record = FlightBookRecord(model: self.rcModelViewModel!.model!,
                    battery: self.batteryViewModel!.battery!,
                    stopwatch: stopwatch)

            return GlobalDataStore.flightBook!.saveRecord(record).on(completed: {
                self.reset()
            })
        }
    }()
}
