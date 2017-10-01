import ReactiveSwift

class BatteryViewModel {
    var canStart = MutableProperty(false)

    var battery: Battery! {
        didSet(newValue) {
            self.canStart.value = (newValue != nil)
        }
    }
}
