//
// Created by Anton Matosov [CTR] on 9/27/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import ReactiveCocoa
import Rex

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

//    // Our custom view from the XIB file
//    var view: UIView!
//
//    func xibSetup() {
//        view = loadViewFromNib()
//
//        // use bounds not frame or it'll be offset
//        view.frame = bounds
//
//        // Make the view stretch with containing view
//        view.autoresizingMask =  [.FlexibleWidth, .FlexibleHeight]
//
//        // Adding custom subview on top of our view (over any custom drawing > see note below)
//        addSubview(view)
//    }
//
//    let nibName = "LabelEditor"
//
//    func loadViewFromNib() -> UIView {
//
//        let bundle = NSBundle(forClass: self.dynamicType)
//        let nib = UINib(nibName: nibName, bundle: bundle)
//        let view = nib.instantiateWithOwner(self, options: nil)[0] as! UIView
//
//        return view
//    }
//
//    public var textProp = MutableProperty<String>("")
//
//    public override init(frame: CGRect) {
//        // 1. setup any properties here
//
//        // 2. call super.init(frame:)
//        super.init(frame: frame)
//
//        // 3. Setup view from .xib file
//        xibSetup()
//    }
//
//    public required init?(coder aDecoder: NSCoder) {
//        super.init(coder: aDecoder)
//        xibSetup()
//    }

}
