import UIKit
import CoreData
import MagicalRecord

@objc(RPxBattery)
public class RPxBattery: _RPxBattery {
    var image: UIImage? {
        get {
            if let data = self.imageData {
                return UIImage(data: data)
            }
            return nil
        }
        set {
            if let newImage = newValue {
                self.imageData = UIImagePNGRepresentation(newImage)
            } else {
                self.imageData = nil
            }
        }
    }

    func setup(withBattery battery: Battery) {
        self.name = battery.name
        self.image = battery.image
        self.capacity = battery.capacity
        self.purchaseDate = battery.purchaseDate
        self.models = (battery.models!)
    }

    static func createSampleBatteryInContext(context: NSManagedObjectContext) -> RPxBattery {
        let battery = RPxBattery(managedObjectContext:context)
        battery.image = UIImage(named:"BatterySample")
        battery.name = "Sample battery"
        return battery
    }
}
