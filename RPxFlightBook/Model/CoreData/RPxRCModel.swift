import UIKit
import CoreData
import MagicalRecord

@objc(RPxRCModel)
public class RPxRCModel: _RPxRCModel {
    var image: UIImage? {
        get {
            return UIImage(data:self.imageData!)
        }
        set {
            self.imageData = UIImagePNGRepresentation(image!)
        }
    }

    static func createSampleModelInContext(context: NSManagedObjectContext) -> RPxRCModel {
        let rcModel = RPxRCModel(managedObjectContext:context)
        rcModel.image = UIImage(named:"CopterSample")
        rcModel.name = "Sample rcModel"
        return rcModel
    }
}
