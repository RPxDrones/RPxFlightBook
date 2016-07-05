//
// Created by Anton Matosov on 7/4/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

import ImagePickerSheetController
import ImagePicker

class NewThingTableViewController: UITableViewController, ImagePickerDelegate {
    @IBOutlet weak var imageButton: UIButton!
    @IBOutlet weak var nameText: UITextField!
    @IBOutlet weak var descriptionText: UITextView!
    @IBOutlet weak var navigationBar: UINavigationBar!

    @IBOutlet weak var saveButton: UIBarButtonItem!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Align nameText and descriptionText left inset for placeholder and text
        self.descriptionText.textContainer.lineFragmentPadding = 7.0
    }

    override func preferredStatusBarStyle() -> UIStatusBarStyle {
        return .LightContent;
    }

    override func tableView(tableView: UITableView, heightForRowAtIndexPath indexPath: NSIndexPath) -> CGFloat {
        return UITableViewAutomaticDimension
    }

    override func tableView(tableView: UITableView, estimatedHeightForRowAtIndexPath indexPath: NSIndexPath) -> CGFloat {
        return 44.0
    }

    @IBAction func selectPhoto() {
        let controller = ImagePickerSheetController(mediaType: .ImageAndVideo)
        controller.addAction(ImagePickerAction(title: NSLocalizedString("Take Photo", comment: "Action Title"),
                secondaryTitle: NSLocalizedString("Add comment", comment: "Action Title"), handler: {
            _ in
            self.presentImagePickerController(.Camera)
        }, secondaryHandler: {
            _, numberOfPhotos in
            print("Comment \(numberOfPhotos) photos")
        }))
        controller.addAction(ImagePickerAction(title: NSLocalizedString("Photo Library", comment: "Action Title"),
                secondaryTitle: { NSString.localizedStringWithFormat(NSLocalizedString("ImagePickerSheet.button1.Send %lu Photo", comment: "Action Title"), $0) as String }, handler: {
            _ in
            self.presentImagePickerController(.PhotoLibrary)
        }, secondaryHandler: {
            _, numberOfPhotos in
            print("Send \(controller.selectedImageAssets)")
        }))
        controller.addAction(ImagePickerAction(title: NSLocalizedString("Cancel", comment: "Action Title"), style: .Cancel, handler: {
            _ in
            print("Cancelled")
        }))

        presentViewController(controller, animated: true, completion: nil)
    }

    private func presentImagePickerController(source: UIImagePickerControllerSourceType) {
//        UIImagePickerVie

        let imagePickerController = ImagePickerController()
//        imagePickerController.delegate = self
        imagePickerController.imageLimit = 1
        presentViewController(imagePickerController, animated: true, completion: nil)
    }

    func wrapperDidPress(images: [UIImage]) {

    }
    func doneButtonDidPress(images: [UIImage]) {

    }
    func cancelButtonDidPress() {

    }


    @IBAction func save() {
    }

    @IBAction func dismiss() {
        self.dismissViewControllerAnimated(true, completion: nil)
    }
}
