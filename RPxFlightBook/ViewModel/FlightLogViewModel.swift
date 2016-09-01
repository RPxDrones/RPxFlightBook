import Foundation
import ReactiveCocoa
import Rex

class FlightLogViewModel {

    var logEntries = MutableProperty<[FlightLogEntryViewModel]>([FlightLogEntryViewModel]())
    var inEditMode = MutableProperty<Bool>(false)
    var editButtonTitle = MutableProperty<NSString>("")
    var sortButtonTitle = MutableProperty<NSString>("")
    var filterButtonTitle = MutableProperty<NSString>("")
    var groupButtonTitle = MutableProperty<NSString>("")
    var deleteAllButtonTitle = MutableProperty<NSString>("")

    private let flightBookDataStore: FlightBookDataStore

    init() {
        self.flightBookDataStore = GlobalDataStore.flightBook!

        self.flightBookDataStore.records.producer.start {
            records in

            var newEntries = [FlightLogEntryViewModel]()
            for record in records.value as! [FlightBookRecord] {
                newEntries += [FlightLogEntryViewModel(record: record)]
            }
            self.logEntries.value = newEntries
        }
    }

    typealias EditAction = Action<Void, Void, NSError>

    lazy var toggleEditing: EditAction = {
        var enabled = MutableProperty(false)
        enabled <~ self.logEntries.producer.map {
            $0.count > 0
        }

        var action = EditAction(enabledIf: enabled) {
            _ in
            return SignalProducer.empty
            .on(event: { print($0) })
            .delay(2.0, onScheduler: ReactiveCocoa.QueueScheduler.mainQueueScheduler)
            .on(event: { print($0) })
        }

        return action
    }()
}
