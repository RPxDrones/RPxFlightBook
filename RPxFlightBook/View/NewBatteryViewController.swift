//
// Created by Anton Matosov on 7/3/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

class NewBatteryViewController : UIViewController {
    @IBOutlet weak var imageButton: UIButton!
    @IBOutlet weak var nameText: UITextField!
    @IBOutlet weak var descriptionText: UITextView!
    @IBOutlet weak var navigationBar: UINavigationBar!

    @IBOutlet weak var saveButton: UIBarButtonItem!

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func save() {

    }

    @IBAction func dismiss() {
        self.dismissViewControllerAnimated(true, completion: nil)
    }

}
