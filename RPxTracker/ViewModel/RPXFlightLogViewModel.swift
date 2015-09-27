import Foundation
import ReactiveCocoa
import Rex

class RPxFlightLogViewModel {

    var logEntries = MutableProperty<[RPxFlightLogEntryViewModel]>([RPxFlightLogEntryViewModel]())
    var inEditMode = MutableProperty<Bool>(false)
    var editButtonTitle = MutableProperty<NSString>("")
    var sortButtonTitle = MutableProperty<NSString>("")
    var filterButtonTitle = MutableProperty<NSString>("")
    var groupButtonTitle = MutableProperty<NSString>("")
    var deleteAllButtonTitle = MutableProperty<NSString>("")

    private var model = RPxFlightLog()

    init() {
        self.model.records.producer.start {
            records in

            var newEntries = [RPxFlightLogEntryViewModel]()
            for record in records.value! {
                newEntries += [RPxFlightLogEntryViewModel(record: record)]
            }
            self.logEntries.value = newEntries
        }
    }

    typealias EditAction = Action<Int, String, NSError>

    lazy var toggleEditing: EditAction = {
        var enabled = MutableProperty(false)

        enabled <~ self.logEntries.producer.map {
            _ in
            return self.logEntries.value.count > 0
        }

        var action = EditAction(enabledIf: enabled) {
            _ in
//            return (RACSignal.returns(nil)).logAll().delay(2.0).logAll()
            return SignalProducer(value: "none").on(event:{ print($0) }).delay(2.0, onScheduler: ReactiveCocoa.QueueScheduler.mainQueueScheduler).on(event:{ print($0) })
        }

        return action
    }()
}
