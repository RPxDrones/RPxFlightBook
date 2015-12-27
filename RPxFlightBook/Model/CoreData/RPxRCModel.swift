import UIKit
import CoreData
import MagicalRecord

@objc(RPxRCModel)
public class RPxRCModel: _RPxRCModel {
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

    static func createSampleModelInContext(context: NSManagedObjectContext) -> RPxRCModel {
        let rcModel = RPxRCModel(managedObjectContext: context)
        rcModel.image = UIImage(named: "CopterSample")
        rcModel.name = "Sample rcModel"
        return rcModel
    }
}
