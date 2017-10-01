import Foundation

import ReactiveSwift
import Result
import ReactiveCocoa

class FlightTrackerViewModel {
    var stopwatch = Stopwatch()

    typealias ButtonAction = Action<Void, Void, NoError>

    var currentTime = MutableProperty<String?>("")
    var pauseResumeTitle = MutableProperty<String>("")
    var startStopTitle = MutableProperty<String>("")
    var flightLog = MutableProperty<String>("")

    var hasDataToSave = MutableProperty(false)
    var running = MutableProperty(false)
    var canStart = MutableProperty(false)

    var rcModelViewModel = RCModelViewModel()
    var batteryViewModel = BatteryViewModel()

    init() {

        self.running <~ self.stopwatch.running
        self.canStart <~ self.rcModelViewModel.canStart.and(self.batteryViewModel.canStart)

        self.canStart.value = false

        self.pauseResumeTitle <~ self.running.producer.map {
//            $0 ? "\u{23F8}" : "\u{25B6}"
            $0 ? "Pause" : "Resume"
        }

        self.startStopTitle <~ self.hasDataToSave.producer.map {
            $0 ? "Save" : "Start"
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

    lazy var startOrSaveAction: ButtonAction = {
        return ButtonAction(enabledIf: self.canStart) {
            _ in

            if self.hasDataToSave.value {
                return self.saveFlightRecord()
            } else {
                self.start()
                return SignalProducer.empty
            }
        }
    }()

    func start() {
        self.stopwatch.start()
        self.hasDataToSave.value = true
    }

    func saveFlightRecord() -> SignalProducer<Void, NoError> {
        self.stopwatch.pause()

        self.reset()
        return SignalProducer.empty
//        let record = FlightBookRecord(model: self.rcModelViewModel.model,
//                battery: self.batteryViewModel.battery,
//                stopwatch: self.stopwatch)
//
//        return GlobalDataStore.flightBook!.saveRecord(record).on(completed: {
//            self.reset()
//        })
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
}
