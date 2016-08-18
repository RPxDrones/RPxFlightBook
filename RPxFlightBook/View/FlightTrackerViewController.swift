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
    @IBOutlet weak var modelQuickSelection: UIView!
    @IBOutlet weak var batteryQuickSelection: UIView!
    @IBOutlet weak var quickSelectionSeparator: UIView!

    private var viewModel = FlightTrackerViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()

        self.modelQuickSelection.hidden = true
        self.batteryQuickSelection.hidden = true
        self.quickSelectionSeparator.hidden = true

        self.timeLabel.rex_text <~ self.viewModel.currentTime
        self.pauseTimerButton.rex_title <~ self.viewModel.pauseResumeTitle
        self.startSaveButton.rex_title <~ self.viewModel.startStopTitle

        self.topControlsArea.rex_visibleAnimated <~ self.viewModel.hasDataToSave

        self.startSaveButton.rex_pressed.value = CocoaAction(self.viewModel.startOrSaveAction, input: Void())
        self.pauseTimerButton.rex_pressed.value = CocoaAction(self.viewModel.pauseOrResumeAction, input: Void())
        self.resetTimerButton.rex_pressed.value = CocoaAction(self.viewModel.resetAction, input: Void())

        let endEditingTap = UITapGestureRecognizer(target: self, action: "handleTap:")
        endEditingTap.cancelsTouchesInView = false
        self.view.addGestureRecognizer(endEditingTap)
    }

    private func handleTap(sender: UITapGestureRecognizer) {
        if sender.state == .Ended {
            self.view.endEditing(true)
        }
    }

    @IBAction private func selectModel() {
        UIView.animateWithDuration(0.2) {
            if !self.batteryQuickSelection.hidden {
                self.batteryQuickSelection.hidden = true
            }

            self.modelQuickSelection.hidden = !self.modelQuickSelection.hidden

            self.quickSelectionSeparator.hidden = self.modelQuickSelection.hidden
        }
    }

    @IBAction private func selectBattery() {
        UIView.animateWithDuration(0.2) {
            if !self.modelQuickSelection.hidden {
                self.modelQuickSelection.hidden = true
            }

            self.batteryQuickSelection.hidden = !self.batteryQuickSelection.hidden

            self.quickSelectionSeparator.hidden = self.batteryQuickSelection.hidden
        }
    }

    override func preferredStatusBarStyle() -> UIStatusBarStyle {
        return .LightContent;
    }
}

