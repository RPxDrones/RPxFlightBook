import UIKit

class RPxFlightLogEntryViewModel {
    var batteryImage: UIImage?
    var modelImage: UIImage?

    var startDateTime: String
    var durationTime: String

    init(record: RPxFlightLogRecord) {
        self.batteryImage = record.battery?.image
        self.modelImage = record.model?.image
        self.startDateTime = RPxFormatters.sharedInstance.formatDateTime(record.startTime!)
        self.durationTime = RPxFormatters.sharedInstance.formatDuration(record.duration)
    }
}
