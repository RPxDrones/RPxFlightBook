import UIKit

class FlightLogEntryViewModel {
    var batteryImage: UIImage?
    var modelImage: UIImage?

    var startDateTime: String
    var durationTime: String

    init(record: FlightBookRecord) {
        self.batteryImage = record.battery.image?.asUIImage()
        self.modelImage = record.model.image?.asUIImage()
        self.startDateTime = Formatters.sharedInstance.formatDateTime(record.startTime)
        self.durationTime = Formatters.sharedInstance.formatDuration(record.duration)
    }
}
