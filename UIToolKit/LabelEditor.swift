//
// Created by Anton Matosov [CTR] on 9/27/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit

@IBDesignable
public class LabelEditor: NibDesignable {
    @IBInspectable @IBOutlet weak var textInput: UITextField!
    @IBInspectable @IBOutlet weak var label: UILabel!

    @IBInspectable var text: String = "Sample text" {
        didSet {
            label.text = text
            textInput.text = text
        }
    }

}
