//
//  RPxFlightTrackerViewController.swift
//  RPxTracker
//
//  Created by Anton Matosov [CTR] on 9/26/15.
//  Copyright © 2015 RPxCopter Team. All rights reserved.
//

import UIKit
import ReactiveCocoa
import Rex
import HTPressableButton


extension UIView {
    /// Wraps a view's `hidden` value in a bindable property.
    public var rex_hidden: MutableProperty<Bool> {
        return rex_valueProperty(&hidden,
                { [weak self] in self?.hidden ?? false },
                { [weak self] in self?.hidden = $0 })
    }

    /// Wraps and negates view's `hidden` value in a bindable property.
    public var rex_visible: MutableProperty<Bool> {
        return rex_valueProperty(&visible,
                { [weak self] in !(self?.hidden ?? false) },
                { [weak self] in self?.hidden = !$0 })
    }
}

private var hidden: UInt8 = 0
private var visible: UInt8 = 0

class RPxFlightTrackerViewController: UIViewController {

    @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var startTimer: UIButton!
    @IBOutlet weak var pauseTimer: UIButton!
    @IBOutlet weak var resetTimer: UIButton!
    @IBOutlet weak var saveLogRecord: UIButton!
    @IBOutlet weak var selectModel: UIButton!
    @IBOutlet weak var selectBattery: UIButton!
    @IBOutlet weak var topControlsArea: UIView!

    private var viewModel = RPxStopwatchViewModel()

    lazy var startTimerAction: CocoaAction = {
        return CocoaAction(self.viewModel.startAction, input: Void())
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        self.timeLabel.rex_text <~ self.viewModel.currentTime
        self.pauseTimer.rex_title <~ self.viewModel.pauseResumeTitle

        self.startTimer.rex_hidden <~ self.viewModel.hasDataToSave
        self.topControlsArea.rex_visible <~ self.viewModel.hasDataToSave
        self.saveLogRecord.rex_visible <~ self.viewModel.hasDataToSave

        self.startTimer.rex_pressed.value = CocoaAction(self.viewModel.startAction, input: Void())
        self.pauseTimer.rex_pressed.value = CocoaAction(self.viewModel.pauseOrResumeAction, input: Void())
        self.resetTimer.rex_pressed.value = CocoaAction(self.viewModel.resetAction, input: Void())
        self.saveLogRecord.rex_pressed.value = CocoaAction(self.viewModel.storeAction, input: Void())
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
}

