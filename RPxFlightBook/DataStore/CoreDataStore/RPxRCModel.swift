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

    func setup(withModel model: RCModel) {
        self.image = model.image
        self.name = model.name
        self.purchaseDate = model.purchaseDate
        self.batteries = model.batteries!
        self.logRecords = model.logRecords!
    }

    static func createSampleModelInContext(context: NSManagedObjectContext) -> RPxRCModel {
        let rcModel = RPxRCModel(managedObjectContext: context)
        rcModel.image = UIImage(named: "CopterSample")
        rcModel.name = "Sample rcModel"
        return rcModel
    }
}
