//
// Created by Anton Matosov on 9/27/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit

@IBDesignable
open class NibDesignable: UIView {

    @IBInspectable var bundleIdentifier: String?

    // MARK: - Initializer
    public override init(frame: CGRect) {
        super.init(frame: frame)
        self.setupNib()
    }

    // MARK: - NSCoding
    public required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        self.setupNib()
    }

    // MARK: - Nib loading

    /**
        Called in init(frame:) and init(aDecoder:) to load the nib and add it as a subview.
    */
    fileprivate func setupNib() {
        let view = self.loadNib()
        view.frame = self.bounds
        view.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        self.addSubview(view)

        self.initView()
    }

    // Override point for superclasses
    internal func initView() {

    }

    /**
        Called to load the nib in setupNib().

        - returns: UIView instance loaded from a nib file.
    */
    open func loadNib() -> UIView {
        var bundle: Bundle
        bundle = Bundle(for: self.classForCoder)
        let nibName = self.nibName()
        let xib = bundle.loadNibNamed(nibName, owner: self, options: nil)
        return xib![0] as! UIView
    }

    /**
        Called in the default implementation of loadNib(). Default is class name.

        - returns: Name of a single view nib file.
    */
    open func nibName() -> String {
        return self.classForCoder.description().components(separatedBy: ".").last!
    }
}
