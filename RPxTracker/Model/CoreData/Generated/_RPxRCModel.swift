// DO NOT EDIT. This file is machine-generated and constantly overwritten.
// Make changes to RPxRCModel.swift instead.

import CoreData

public enum RPxRCModelAttributes: String {
    case imageData = "imageData"
    case name = "name"
    case purchaseDate = "purchaseDate"
}

public enum RPxRCModelRelationships: String {
    case batteries = "batteries"
    case logRecords = "logRecords"
}

@objc public
class _RPxRCModel: NSManagedObject {

    // MARK: - Class methods

    public class func entityName () -> String {
        return "RCModel"
    }

    public class func entity(managedObjectContext: NSManagedObjectContext!) -> NSEntityDescription! {
        return NSEntityDescription.entityForName(self.entityName(), inManagedObjectContext: managedObjectContext);
    }

    // MARK: - Life cycle methods

    public override init(entity: NSEntityDescription, insertIntoManagedObjectContext context: NSManagedObjectContext!) {
        super.init(entity: entity, insertIntoManagedObjectContext: context)
    }

    public convenience init(managedObjectContext: NSManagedObjectContext!) {
        let entity = _RPxRCModel.entity(managedObjectContext)
        self.init(entity: entity, insertIntoManagedObjectContext: managedObjectContext)
    }

    // MARK: - Properties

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
    var batteries: NSSet

    @NSManaged public
    var logRecords: NSSet

}

extension _RPxRCModel {

    func addBatteries(objects: NSSet) {
        let mutable = self.batteries.mutableCopy() as! NSMutableSet
        mutable.unionSet(objects as! Set<NSObject>)
        self.batteries = mutable.copy() as! NSSet
    }

    func removeBatteries(objects: NSSet) {
        let mutable = self.batteries.mutableCopy() as! NSMutableSet
        mutable.minusSet(objects as! Set<NSObject>)
        self.batteries = mutable.copy() as! NSSet
    }

    func addBatteriesObject(value: RPxBattery!) {
        let mutable = self.batteries.mutableCopy() as! NSMutableSet
        mutable.addObject(value)
        self.batteries = mutable.copy() as! NSSet
    }

    func removeBatteriesObject(value: RPxBattery!) {
        let mutable = self.batteries.mutableCopy() as! NSMutableSet
        mutable.removeObject(value)
        self.batteries = mutable.copy() as! NSSet
    }

}

extension _RPxRCModel {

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

