import Foundation
import ReactiveCocoa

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
            for record in records.value!
            {
                newEntries += [RPxFlightLogEntryViewModel(record: record)]
            }
            self.logEntries.value = newEntries
        }
    }

    typealias EditAction = Action<Int, String, NSError>

    lazy var toggleEditing: EditAction = {
        var hasLogEntries = self.logEntries.producer.map { val in
            return val != nil
        }
        var enabled = MutableProperty(false)
        var action = Action(enabledIf: enabled) {
            (val : Int) -> SignalProducer<String, NSError> in
//            return (RACSignal.returns(nil)).logAll().delay(2.0).logAll()
            return SignalProducer { observer, disposable in
                sendNext(observer, "next")
            }
        }

        return action
    }()
}
