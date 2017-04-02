//
// Created by Anton Matosov on 8/10/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

class ImageButton: UIButton {

    override func backgroundRect(forBounds bounds: CGRect) -> CGRect {
        if let backgroundImage = self.backgroundImage(for: self.state) {
            let maxWidth = self.frame.width

            let xDelta = maxWidth / backgroundImage.size.width
            let yDelta = maxWidth / backgroundImage.size.height
            let delta = xDelta > yDelta ? xDelta : yDelta

            let x = floorf(Float(self.bounds.size.width - (backgroundImage.size.width * delta)) / 2)
            let y = floorf(Float(self.bounds.size.height - (backgroundImage.size.height * delta)) / 2)

            return CGRect(x: CGFloat(x), y: CGFloat(y),
                    width: backgroundImage.size.width * delta, height: backgroundImage.size.height * delta)
        } else {
            return super.backgroundRect(forBounds: bounds)
        }

    }

}
