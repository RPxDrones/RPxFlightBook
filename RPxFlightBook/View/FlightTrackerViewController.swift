//
//  Created by Anton Matosov on 9/26/15.
//  Copyright © 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import ReactiveSwift
import ReactiveCocoa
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

    fileprivate var viewModel = FlightTrackerViewModel()

    override func viewDidLoad() {
        super.viewDidLoad()

        self.modelQuickSelection.isHidden = true
        self.batteryQuickSelection.isHidden = true
        self.quickSelectionSeparator.isHidden = true

        self.timeLabel.reactive.text <~ self.viewModel.currentTime
        self.pauseTimerButton.reactive.title <~ self.viewModel.pauseResumeTitle
        self.startSaveButton.reactive.title <~ self.viewModel.startStopTitle

        self.topControlsArea.reactive.isVisibleAnimated <~ self.viewModel.hasDataToSave

        self.startSaveButton.reactive.pressed = CocoaAction(self.viewModel.startOrSaveAction, input: Void())
        self.pauseTimerButton.reactive.pressed = CocoaAction(self.viewModel.pauseOrResumeAction, input: Void())
        self.resetTimerButton.reactive.pressed = CocoaAction(self.viewModel.resetAction, input: Void())

        let endEditingTap = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        endEditingTap.cancelsTouchesInView = false
        self.view.addGestureRecognizer(endEditingTap)

    }

    func handleTap(_ sender: UITapGestureRecognizer) {
        if sender.state == .ended {
            self.view.endEditing(true)
        }
    }

    @IBAction fileprivate func selectModel() {
        UIView.animate(withDuration: 0.2, animations: {
            if !self.batteryQuickSelection.isHidden {
                self.batteryQuickSelection.isHidden = true
            }

            self.modelQuickSelection.isHidden = !self.modelQuickSelection.isHidden

            self.quickSelectionSeparator.isHidden = self.modelQuickSelection.isHidden
        }) 
    }

    @IBAction fileprivate func selectBattery() {
        UIView.animate(withDuration: 0.2, animations: {
            if !self.modelQuickSelection.isHidden {
                self.modelQuickSelection.isHidden = true
            }

            self.batteryQuickSelection.isHidden = !self.batteryQuickSelection.isHidden

            self.quickSelectionSeparator.isHidden = self.batteryQuickSelection.isHidden
        }) 
    }

    override var preferredStatusBarStyle : UIStatusBarStyle {
        return .lightContent;
    }
}

