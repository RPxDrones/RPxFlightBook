import Foundation
import ReactiveSwift
import ReactiveCocoa

class FlightLogViewModel {

    var logEntries = MutableProperty([FlightLogEntryViewModel]())
    var inEditMode = MutableProperty(false)
    var editButtonTitle = MutableProperty("")
    var sortButtonTitle = MutableProperty("")
    var filterButtonTitle = MutableProperty("")
    var groupButtonTitle = MutableProperty("")
    var deleteAllButtonTitle = MutableProperty("")

    fileprivate let flightBookDataStore: FlightBookDataStore

    typealias Record = FlightBookDataStore.EntityType
    typealias Records = FlightBookDataStore.EntityAnyCollection
    var records = MutableProperty<Records?>(nil)

    init() {
        self.flightBookDataStore = GlobalDataStore.flightBook!

        self.flightBookDataStore.fetch(matching: "", offset: 0, count: 10).startWithResult {
            records in
            self.records.value = records.value

            var newEntries = [FlightLogEntryViewModel]()
            for record in records.value! {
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
            .delay(2.0, on: QueueScheduler.main)
            .on(event: { print($0) })
        }

        return action
    }()
}
