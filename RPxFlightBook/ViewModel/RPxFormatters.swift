import Foundation

class RPxFormatters {
    static var sharedInstance = RPxFormatters()

    lazy var dateTimeFormatter : NSDateFormatter = {
        var formatter = NSDateFormatter()
        formatter.dateFormat = "MMM dd, YYYY HH:mm"
        return formatter
    }()

    lazy var shortDateTimeFormatter : NSDateFormatter = {
        var formatter = NSDateFormatter()
        formatter.dateFormat = "MMM dd, HH:mm"
        return formatter
    }()

    lazy var durationTimeFormatter : NSDateFormatter = {
        var formatter = NSDateFormatter()
        formatter.calendar = self.calendar
        formatter.dateFormat = "HH:mm:ss.SS"
        return formatter
    }()

    lazy var durationShortTimeFormatter : NSDateFormatter = {
        var formatter = NSDateFormatter()
        formatter.calendar = self.calendar
        formatter.dateFormat = "mm:ss.SS"
        return formatter
    }()

    lazy var calendar : NSCalendar = {
        let calendar = NSCalendar.autoupdatingCurrentCalendar().copy() as! NSCalendar
        calendar.timeZone = NSTimeZone(forSecondsFromGMT:0)
        return calendar
    }()

    lazy var currentYear : Int = {
        return self.calendar.component(.Year, fromDate: NSDate())
    }()

    func formatDateTime(dateTime: NSDate) -> String {
        let year = self.calendar.component(.Year, fromDate: dateTime)
        let formatter = (year == self.currentYear) ? self.shortDateTimeFormatter : self.dateTimeFormatter
        return formatter.stringFromDate(dateTime)
    }

    func formatDurationTime(duration: NSDate) -> String {
        let hours = self.calendar.component(.Hour, fromDate: duration)
        let formatter = hours > 0 ? self.durationTimeFormatter : self.durationShortTimeFormatter
        return formatter.stringFromDate(duration)
    }

    func formatDuration(numberDuration: NSNumber?) -> String {
        return self.formatDuration(numberDuration?.doubleValue)
    }

    func formatDuration(timeInterval: NSTimeInterval) -> String {
        return self.formatDurationTime(NSDate(timeIntervalSinceReferenceDate:timeInterval))
    }
}
