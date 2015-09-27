import UIKit
import CoreData
import MagicalRecord

@objc(RPxBattery)
public class RPxBattery: _RPxBattery {
    var image: UIImage? {
        get {
            return UIImage(data:self.imageData!)
        }
        set {
            self.imageData = UIImagePNGRepresentation(image!)
        }
    }

    static func createSampleBatteryInContext(context: NSManagedObjectContext) -> RPxBattery {
        let battery = RPxBattery(managedObjectContext:context)
        battery.image = UIImage(named:"BatterySample")
        battery.name = "Sample battery"
        return battery
    }
}
