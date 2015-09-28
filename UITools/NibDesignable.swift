//
// Created by Anton Matosov [CTR] on 9/27/15.
// Copyright (c) 2015 RPxCopter Team. All rights reserved.
//

import UIKit

@IBDesignable
public class NibDesignable: UIView {

    // MARK: - Initializer
    override init(frame: CGRect) {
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
    private func setupNib() {
        let view = self.loadNib()
        view.frame = self.bounds
        view.autoresizingMask = [.FlexibleWidth, .FlexibleHeight]
        self.addSubview(view)
    }

    /**
        Called to load the nib in setupNib().

        :returns: UIView instance loaded from a nib file.
    */
    public func loadNib() -> UIView {
//        let bundle = NSBundle(identifier: "org.rpxcopter.UITools")
//        let nibName = self.nibName()
//        let xib = bundle!.loadNibNamed(nibName, owner: self, options: nil)
//        return xib[0] as! UIView
    
        let bundle = NSBundle(forClass: self.dynamicType)
        let nibName = self.nibName()
        let xib = bundle.loadNibNamed(nibName, owner: self, options: nil)
        return xib[0] as! UIView
    }

    /**
        Called in the default implementation of loadNib(). Default is class name.

        :returns: Name of a single view nib file.
    */
    public func nibName() -> String {
        return self.dynamicType.description().componentsSeparatedByString(".").last!
    }
}
