import Foundation

class Formatters {
    static var sharedInstance = Formatters()

    lazy var dateTimeFormatter : DateFormatter = {
        var formatter = DateFormatter()
        formatter.dateFormat = "MMM dd, YYYY HH:mm"
        return formatter
    }()

    lazy var shortDateTimeFormatter : DateFormatter = {
        var formatter = DateFormatter()
        formatter.dateFormat = "MMM dd, HH:mm"
        return formatter
    }()

    lazy var durationTimeFormatter : DateFormatter = {
        var formatter = DateFormatter()
        formatter.calendar = self.calendar
        formatter.dateFormat = "HH:mm:ss.SS"
        return formatter
    }()

    lazy var durationShortTimeFormatter : DateFormatter = {
        var formatter = DateFormatter()
        formatter.calendar = self.calendar
        formatter.dateFormat = "mm:ss.SS"
        return formatter
    }()

    lazy var calendar : Calendar = {
        let calendar = (Calendar.autoupdatingCurrent as NSCalendar).copy() as! Calendar
        calendar.timeZone = TimeZone(secondsFromGMT:0)
        return calendar
    }()

    lazy var currentYear : Int = {
        return (self.calendar as NSCalendar).component(.year, from: Date())
    }()

    func formatDateTime(_ dateTime: Date) -> String {
        let year = (self.calendar as NSCalendar).component(.year, from: dateTime)
        let formatter = (year == self.currentYear) ? self.shortDateTimeFormatter : self.dateTimeFormatter
        return formatter.string(from: dateTime)
    }

    func formatDurationTime(_ duration: Date) -> String {
        let hours = (self.calendar as NSCalendar).component(.hour, from: duration)
        let formatter = hours > 0 ? self.durationTimeFormatter : self.durationShortTimeFormatter
        return formatter.string(from: duration)
    }

    func formatDuration(_ numberDuration: NSNumber?) -> String {
        return self.formatDuration(numberDuration?.doubleValue)
    }

    func formatDuration(_ timeInterval: TimeInterval) -> String {
        return self.formatDurationTime(Date(timeIntervalSinceReferenceDate:timeInterval))
    }
}
