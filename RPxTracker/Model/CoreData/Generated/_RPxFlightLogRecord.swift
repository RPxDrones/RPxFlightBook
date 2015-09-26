// DO NOT EDIT. This file is machine-generated and constantly overwritten.
// Make changes to RPxFlightLogRecord.swift instead.

import CoreData

public enum RPxFlightLogRecordAttributes: String {
    case duration = "duration"
    case startTime = "startTime"
}

public enum RPxFlightLogRecordRelationships: String {
    case battery = "battery"
    case model = "model"
}

@objc public
class _RPxFlightLogRecord: NSManagedObject {

    // MARK: - Class methods

    public class func entityName () -> String {
        return "FlightLogRecord"
    }

    public class func entity(managedObjectContext: NSManagedObjectContext!) -> NSEntityDescription! {
        return NSEntityDescription.entityForName(self.entityName(), inManagedObjectContext: managedObjectContext);
    }

    // MARK: - Life cycle methods

    public override init(entity: NSEntityDescription, insertIntoManagedObjectContext context: NSManagedObjectContext!) {
        super.init(entity: entity, insertIntoManagedObjectContext: context)
    }

    public convenience init(managedObjectContext: NSManagedObjectContext!) {
        let entity = _RPxFlightLogRecord.entity(managedObjectContext)
        self.init(entity: entity, insertIntoManagedObjectContext: managedObjectContext)
    }

    // MARK: - Properties

    @NSManaged public
    var duration: NSNumber?

    // func validateDuration(value: AutoreleasingUnsafeMutablePointer<AnyObject>, error: NSErrorPointer) -> Bool {}

    @NSManaged public
    var startTime: NSDate?

    // func validateStartTime(value: AutoreleasingUnsafeMutablePointer<AnyObject>, error: NSErrorPointer) -> Bool {}

    // MARK: - Relationships

    @NSManaged public
    var battery: RPxBattery?

    // func validateBattery(value: AutoreleasingUnsafeMutablePointer<AnyObject>, error: NSErrorPointer) -> Bool {}

    @NSManaged public
    var model: RPxRCModel?

    // func validateModel(value: AutoreleasingUnsafeMutablePointer<AnyObject>, error: NSErrorPointer) -> Bool {}

}

