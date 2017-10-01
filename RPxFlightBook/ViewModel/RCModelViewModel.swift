
import ReactiveSwift

class RCModelViewModel {
    var canStart = MutableProperty(false)

    var model: RCModel! {
        didSet(newValue) {
            self.canStart.value = (newValue != nil)
        }
    }
}
