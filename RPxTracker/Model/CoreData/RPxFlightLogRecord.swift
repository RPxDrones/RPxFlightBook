import Foundation

@objc(RPxFlightLogRecord)
public class RPxFlightLogRecord: _RPxFlightLogRecord {

    func setupWithModel(model: RPxRCModel?, battery: RPxBattery?, stopwatch: RPxStopwatch) {
        self.model = model
        self.battery = battery
        self.startTime = stopwatch.startTime.value
        self.duration = stopwatch.timeElapsed.value
    }
}
