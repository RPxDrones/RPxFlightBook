//
// Created by Anton Matosov on 7/4/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

import ImagePickerSheetController
import ImagePicker
import Photos

class NewThingTableViewController: UITableViewController,
        ImagePickerDelegate,
        UIImagePickerControllerDelegate,
        UINavigationControllerDelegate {
    @IBOutlet weak var imageButton: UIButton!
    @IBOutlet weak var nameText: UITextField!
    @IBOutlet weak var descriptionText: UITextView!
    @IBOutlet weak var navigationBar: UINavigationBar!

    @IBOutlet weak var saveButton: UIBarButtonItem!

    open var saved = false
    open var name = ""
    open var detailedDescription = ""
    open var selectedImage: UIImage? {
        didSet {
            if let image = self.selectedImage {
                self.imageButton.setBackgroundImage(image, for: UIControlState())
            }
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        // Align nameText and descriptionText left inset for placeholder and text
        self.descriptionText.textContainer.lineFragmentPadding = 7.0
    }

    override var preferredStatusBarStyle : UIStatusBarStyle {
        return .lightContent;
    }

    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }

    override func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        return 44.0
    }

    @IBAction func selectPhoto() {
        let controller = ImagePickerSheetController(mediaType: .Image)
        controller.maximumSelection = 1

        controller.addAction(ImagePickerAction(title: NSLocalizedString("Photo Library", comment: "Action Title"),
                secondaryTitle: NSLocalizedString("Use This Photo", comment: "Action Title"), handler: {
            _ in
            self.selectFromPhotoLibrary()
        }, secondaryHandler: {
            _ in

            if let asset = controller.selectedImageAssets.first {
                let option = PHImageRequestOptions()
                option.synchronous = true

                PHImageManager.defaultManager().requestImageForAsset(asset,
                        targetSize: CGSize(width: 300.0, height: 300.0),
                        contentMode: .AspectFill,
                        options: option) {
                    (selectedImage, info) -> Void in

                    self.selectedImage = selectedImage
                }
            }
        }))
        controller.addAction(ImagePickerAction(title: NSLocalizedString("Take Photo", comment: "Action Title"),
                secondaryTitle: "", handler: {
            _ in
            self.takePhoto()
        }, secondaryHandler: {
            _ in
        }))
        controller.addAction(ImagePickerAction(title: NSLocalizedString("Cancel", comment: "Action Title"), style: .Cancel, handler: {
            _ in
        }))

        presentViewController(controller, animated: true, completion: nil)
    }


    fileprivate func selectFromPhotoLibrary() {
        let imagePicker = UIImagePickerController()
        imagePicker.delegate = self
        imagePicker.allowsEditing = false
        imagePicker.sourceType = .photoLibrary
        present(imagePicker, animated: true, completion: nil)
    }

    fileprivate func takePhoto() {
        let imagePickerController = ImagePickerController()
        imagePickerController.delegate = self
        imagePickerController.imageLimit = 1

        presentViewController(imagePickerController, animated: true, completion: nil)
    }

    func wrapperDidPress(_ imagePicker: ImagePickerController, images: [UIImage]) {
        self.selectedImage = images.first
        imagePicker.dismissViewControllerAnimated(true, completion: nil)
    }

    func doneButtonDidPress(_ imagePicker: ImagePickerController, images: [UIImage]) {
        self.selectedImage = images.first
        imagePicker.dismissViewControllerAnimated(true, completion: nil)
    }

    func cancelButtonDidPress(_ imagePicker: ImagePickerController) {
        imagePicker.dismissViewControllerAnimated(true, completion: nil)
    }

    fileprivate func imagePickerController(_ picker: UIImagePickerController!, didFinishPickingMediaWithInfo info: [String:AnyObject]) {
        self.selectedImage = (info[UIImagePickerControllerEditedImage] ?? info[UIImagePickerControllerOriginalImage]) as! UIImage?

        picker.dismiss(animated: true, completion: nil)
    }

    fileprivate func imagePickerControllerDidCancel(_ picker: UIImagePickerController!) {
        picker.dismiss(animated: true, completion: nil)
    }

    @IBAction fileprivate func save() {
        self.name = self.nameText.text ?? ""
        self.detailedDescription = self.descriptionText.text ?? ""
        self.saved = true

        dismiss()
    }

    @IBAction func dismiss() {
        self.dismiss(animated: true, completion: nil)
    }
}
