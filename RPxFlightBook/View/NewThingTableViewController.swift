//
// Created by Anton Matosov on 7/4/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

class NewThingTableViewController: UITableViewController {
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
    }

    @IBAction func save() {
    }

    @IBAction func dismiss() {
        self.dismissViewControllerAnimated(true, completion: nil)
    }
}
