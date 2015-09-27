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
    @IBOutlet weak var flightLogLabel: UILabel!
    @IBOutlet weak var startTimer: UIButton!
    @IBOutlet weak var pauseTimer: UIButton!
    @IBOutlet weak var resetTimer: UIButton!
    @IBOutlet weak var saveLogRecord: UIButton!
    @IBOutlet weak var selectModel: UIButton!
    @IBOutlet weak var selectBattery: UIButton!

    private var viewModel = RPxStopwatchViewModel()

    lazy var startTimerAction: CocoaAction = {
        return CocoaAction(self.viewModel.startAction, input: Void())
    }()

    override func viewDidLoad() {
        super.viewDidLoad()


        self.timeLabel.rex_text <~ self.viewModel.currentTime

        self.startTimer.rex_pressed.value = CocoaAction(self.viewModel.startAction, input: Void())
        self.pauseTimer.rex_pressed.value = CocoaAction(self.viewModel.pauseAction, input: Void())
        self.resetTimer.rex_pressed.value = CocoaAction(self.viewModel.resetAction, input: Void())
        self.saveLogRecord.rex_pressed.value = CocoaAction(self.viewModel.storeAction, input: Void())

        self.startTimer.rex_hidden <~ self.viewModel.running
        self.startTimer.rex_hidden <~ self.viewModel.running
        self.startTimer.rex_hidden <~ self.viewModel.running
        self.saveLogRecord.rex_visible <~ self.viewModel.hasDataToSave
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
}

