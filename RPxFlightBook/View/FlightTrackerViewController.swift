//
//  Created by Anton Matosov on 9/26/15.
//  Copyright © 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import ReactiveCocoa
import Rex
import UIToolKit

class FlightTrackerViewController: UIViewController {

    @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var startSaveButton: UIButton!
    @IBOutlet weak var pauseTimerButton: UIButton!
    @IBOutlet weak var resetTimerButton: UIButton!

    @IBOutlet weak var selectModelButton: UIButton!
    @IBOutlet weak var selectBatteryButton: UIButton!
    @IBOutlet weak var topControlsArea: UIView!
    @IBOutlet weak var quickSelectionCollectionView: UICollectionView!

    private var viewModel = FlightTrackerViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()

        self.quickSelectionCollectionView.hidden = true

        self.timeLabel.rex_text <~ self.viewModel.currentTime
        self.pauseTimerButton.rex_title <~ self.viewModel.pauseResumeTitle
        self.startSaveButton.rex_title <~ self.viewModel.startStopTitle
        self.startSaveButton.rex_enabled <~ self.viewModel.canStart
//        self.viewModel.canStart.producer.on(next: {
//            print("Can start: \($0)")
//        })

        self.topControlsArea.rex_visibleAnimated <~ self.viewModel.hasDataToSave

        self.startSaveButton.rex_pressed.value = CocoaAction(self.viewModel.startOrSaveAction, input: Void())
        self.pauseTimerButton.rex_pressed.value = CocoaAction(self.viewModel.pauseOrResumeAction, input: Void())
        self.resetTimerButton.rex_pressed.value = CocoaAction(self.viewModel.resetAction, input: Void())
    }

    override func preferredStatusBarStyle() -> UIStatusBarStyle {
        return .LightContent;
    }

    override func touchesBegan(touches: Set<UITouch>, withEvent event: UIEvent?) {
        self.view.endEditing(true)
    }
}

