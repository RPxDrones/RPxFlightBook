import Foundation

@objc(RPxFlightLogRecord)
public class RPxFlightLogRecord: _RPxFlightLogRecord {

    func setup(withRecord record: FlightBookRecord) {
        self.model = RPxRCModel(managedObjectContext: self.managedObjectContext)
        self.model!.setup(withModel: record.model)

        self.battery = RPxBattery(managedObjectContext: self.managedObjectContext)
        self.battery!.setup(withBattery: record.battery)

        self.startTime = record.startTime
        self.duration = record.duration
    }
}
