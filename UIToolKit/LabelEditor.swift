//
// Created by Anton Matosov on 9/27/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import ReactiveSwift
import ReactiveCocoa

@IBDesignable
open class LabelEditor: NibDesignable, UITextFieldDelegate {
    @IBOutlet weak var textInput: UITextField!
    @IBOutlet weak var label: UILabel!
    @IBOutlet weak var minWidthConstraint: NSLayoutConstraint!

    @IBInspectable var text: String = "" {
        didSet {
            self.label.text = text.isEmpty ? self.placeholder : text
            self.textInput.text = text
        }
    }

    @IBInspectable var minWidth: CGFloat = 0 {
        didSet {
            self.minWidthConstraint.constant = minWidth;
        }
    }

    @IBInspectable var placeholder: String = "<tap to edit>" {
        didSet {
            if label.text!.isEmpty {
                label.text = placeholder
            }
            textInput.placeholder = placeholder
        }
    }

    open override var forFirstBaselineLayout: UIView {
        get {
            return self.label
        }
    }

    open override var forLastBaselineLayout: UIView {
        get {
            return self.label
        }
    }

//    public override func viewForBaselineLayout() -> UIView {
//        return self.label
//    }

    internal override func initView() {
        super.initView()

        self.textInput.delegate = self
        self.textInput.font = self.label.font

        let tapGesture = UITapGestureRecognizer()
        tapGesture.numberOfTapsRequired = 1
        tapGesture.numberOfTouchesRequired = 1
        
        tapGesture.reactive.stateChanged.observeValues {
            _ in
            
            self.label.rpx_fadeOut()
            self.textInput.rpx_fadeIn() {
                self.textInput.becomeFirstResponder()
            }
        }
        
        self.label.addGestureRecognizer(tapGesture)
    }


    @IBAction func textFieldDidChange(_ textField: UITextField) {
        self.text = textField.text ?? ""

        self.layoutIfNeeded()
    }

    open func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        self.textInput.resignFirstResponder()
        return false
    }

    open func textFieldDidEndEditing(_ textField: UITextField) {
        finishEditing()
    }

    @IBAction func finishEditing() {
        self.text = self.textInput.text ?? ""

        self.label.rpx_fadeIn()
        self.textInput.rpx_fadeOut()
    }
}
