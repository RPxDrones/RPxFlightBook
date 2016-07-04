//
//  Created by Anton Matosov on 9/26/15.
//  Copyright © 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import ReactiveCocoa
import Rex
import UIToolKit

class RPxFlightTimerViewController: UIViewController {

    @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var startTimer: UIButton!
    @IBOutlet weak var pauseTimer: UIButton!
    @IBOutlet weak var resetTimer: UIButton!
    @IBOutlet weak var saveLogRecord: UIButton!
    @IBOutlet weak var selectModel: UIButton!
    @IBOutlet weak var selectBattery: UIButton!
    @IBOutlet weak var topControlsArea: UIView!

    private var viewModel = FlightTrackerViewModel()

    lazy var startTimerAction: CocoaAction = {
        return CocoaAction(self.viewModel.startAction, input: Void())
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        self.timeLabel.rex_text <~ self.viewModel.currentTime
        self.pauseTimer.rex_title <~ self.viewModel.pauseResumeTitle

        self.startTimer.rex_hiddenAnimated <~ self.viewModel.hasDataToSave
        self.topControlsArea.rex_visibleAnimated <~ self.viewModel.hasDataToSave
        self.saveLogRecord.rex_visibleAnimated <~ self.viewModel.hasDataToSave

        self.startTimer.rex_pressed.value = CocoaAction(self.viewModel.startAction, input: Void())
        self.pauseTimer.rex_pressed.value = CocoaAction(self.viewModel.pauseOrResumeAction, input: Void())
        self.resetTimer.rex_pressed.value = CocoaAction(self.viewModel.resetAction, input: Void())
        self.saveLogRecord.rex_pressed.value = CocoaAction(self.viewModel.storeAction, input: Void())
    }

    override func preferredStatusBarStyle() -> UIStatusBarStyle {
        return .LightContent;
    }

    override func touchesBegan(touches: Set<UITouch>, withEvent event: UIEvent?) {
        self.view.endEditing(true)
    }
}

