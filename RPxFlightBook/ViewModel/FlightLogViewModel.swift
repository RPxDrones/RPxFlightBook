import Foundation
import ReactiveCocoa
import Rex

class FlightLogViewModel {

    var logEntries = MutableProperty([FlightLogEntryViewModel]())
    var inEditMode = MutableProperty(false)
    var editButtonTitle = MutableProperty("")
    var sortButtonTitle = MutableProperty("")
    var filterButtonTitle = MutableProperty("")
    var groupButtonTitle = MutableProperty("")
    var deleteAllButtonTitle = MutableProperty("")

    fileprivate let flightBookDataStore: FlightBookDataStore
    var records =  MutableProperty([FlightBookRecord]())

    init() {
        self.flightBookDataStore = GlobalDataStore.flightBook!

        self.flightBookDataStore.fetch(offset: 0, count: 10).startWithNext {
            records in
            self.records.value = records

            var newEntries = [FlightLogEntryViewModel]()
            for record in records {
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
