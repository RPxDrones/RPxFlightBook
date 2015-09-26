// DO NOT EDIT. This file is machine-generated and constantly overwritten.
// Make changes to RPxBattery.swift instead.

import CoreData

public enum RPxBatteryAttributes: String {
    case capacity = "capacity"
    case imageData = "imageData"
    case name = "name"
    case purchaseDate = "purchaseDate"
}

public enum RPxBatteryRelationships: String {
    case logRecords = "logRecords"
    case models = "models"
}

@objc public
class _RPxBattery: NSManagedObject {

    // MARK: - Class methods

    public class func entityName () -> String {
        return "Battery"
    }

    public class func entity(managedObjectContext: NSManagedObjectContext!) -> NSEntityDescription! {
        return NSEntityDescription.entityForName(self.entityName(), inManagedObjectContext: managedObjectContext);
    }

    // MARK: - Life cycle methods

    public override init(entity: NSEntityDescription, insertIntoManagedObjectContext context: NSManagedObjectContext!) {
        super.init(entity: entity, insertIntoManagedObjectContext: context)
    }

    public convenience init(managedObjectContext: NSManagedObjectContext!) {
        let entity = _RPxBattery.entity(managedObjectContext)
        self.init(entity: entity, insertIntoManagedObjectContext: managedObjectContext)
    }

    // MARK: - Properties

    @NSManaged public
    var capacity: NSNumber?

    // func validateCapacity(value: AutoreleasingUnsafeMutablePointer<AnyObject>, error: NSErrorPointer) -> Bool {}

    @NSManaged public
    var imageData: NSData?

    // func validateImageData(value: AutoreleasingUnsafeMutablePointer<AnyObject>, error: NSErrorPointer) -> Bool {}

    @NSManaged public
    var name: String?

    // func validateName(value: AutoreleasingUnsafeMutablePointer<AnyObject>, error: NSErrorPointer) -> Bool {}

    @NSManaged public
    var purchaseDate: NSDate?

    // func validatePurchaseDate(value: AutoreleasingUnsafeMutablePointer<AnyObject>, error: NSErrorPointer) -> Bool {}

    // MARK: - Relationships

    @NSManaged public
    var logRecords: NSSet

    @NSManaged public
    var models: NSSet

}

extension _RPxBattery {

    func addLogRecords(objects: NSSet) {
        let mutable = self.logRecords.mutableCopy() as! NSMutableSet
        mutable.unionSet(objects as! Set<NSObject>)
        self.logRecords = mutable.copy() as! NSSet
    }

    func removeLogRecords(objects: NSSet) {
        let mutable = self.logRecords.mutableCopy() as! NSMutableSet
        mutable.minusSet(objects as! Set<NSObject>)
        self.logRecords = mutable.copy() as! NSSet
    }

    func addLogRecordsObject(value: RPxFlightLogRecord!) {
        let mutable = self.logRecords.mutableCopy() as! NSMutableSet
        mutable.addObject(value)
        self.logRecords = mutable.copy() as! NSSet
    }

    func removeLogRecordsObject(value: RPxFlightLogRecord!) {
        let mutable = self.logRecords.mutableCopy() as! NSMutableSet
        mutable.removeObject(value)
        self.logRecords = mutable.copy() as! NSSet
    }

}

extension _RPxBattery {

    func addModels(objects: NSSet) {
        let mutable = self.models.mutableCopy() as! NSMutableSet
        mutable.unionSet(objects as! Set<NSObject>)
        self.models = mutable.copy() as! NSSet
    }

    func removeModels(objects: NSSet) {
        let mutable = self.models.mutableCopy() as! NSMutableSet
        mutable.minusSet(objects as! Set<NSObject>)
        self.models = mutable.copy() as! NSSet
    }

    func addModelsObject(value: RPxRCModel!) {
        let mutable = self.models.mutableCopy() as! NSMutableSet
        mutable.addObject(value)
        self.models = mutable.copy() as! NSSet
    }

    func removeModelsObject(value: RPxRCModel!) {
        let mutable = self.models.mutableCopy() as! NSMutableSet
        mutable.removeObject(value)
        self.models = mutable.copy() as! NSSet
    }

}

