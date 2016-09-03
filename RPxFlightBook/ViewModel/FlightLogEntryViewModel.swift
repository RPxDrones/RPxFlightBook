import UIKit

class FlightLogEntryViewModel {
    var batteryImage: UIImage?
    var modelImage: UIImage?

    var startDateTime: String
    var durationTime: String

    init(record: FlightBookRecord) {
        if let image = record.battery.image {
            self.batteryImage = UIImage(image:image)
        }
        if let image = record.model.image {
            self.modelImage = UIImage(image:image)
        }
        self.startDateTime = Formatters.sharedInstance.formatDateTime(record.startTime)
        self.durationTime = Formatters.sharedInstance.formatDuration(record.duration)
    }
}
