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

class RPxFlightTrackerViewController: UIViewController {

    @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var flightLogLabel: UILabel!
    @IBOutlet weak var startPauseTimer: HTPressableButton!
    @IBOutlet weak var resetTimer: HTPressableButton!
    @IBOutlet weak var storeTime: HTPressableButton!

    private var viewModel = RPxStopwatchViewModel()

//@property(weak, nonatomic) IBOutlet UILabel* timeLabel;
//@property(weak, nonatomic) IBOutlet HTPressableButton* startPauseTimer;
//@property(weak, nonatomic) IBOutlet HTPressableButton* resetTimer;
//@property(weak, nonatomic) IBOutlet HTPressableButton* storeTime;
//
//@property(strong, nonatomic) RPxStopwatchViewModel* viewModel;
//@property (weak, nonatomic) IBOutlet UILabel *flightLogLabel;

    typealias ButtonAction = Action<AnyObject?, String, NSError>

    lazy var cocoaAction : CocoaAction = {
        var button = ButtonAction {
            _ in
            self.viewModel.startOrPause()
            return SignalProducer(value: "none")
        }
        return CocoaAction(button, input: nil)
    }()

    override func viewDidLoad() {
        super.viewDidLoad()


        self.timeLabel.rex_text <~ self.viewModel.currentTime
//        self.flightLogLabel.rex_text <~ self.viewModel.flightLog

        self.viewModel.startPauseTitle.producer.start {
            self.startPauseTimer.setTitle($0.value, forState: .Normal)
        }


        self.startPauseTimer.addTarget(self.cocoaAction, action: CocoaAction.selector, forControlEvents: .TouchDown)
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }

    /*
    func viewDidLoad() {
        super.viewDidLoad()
        self.startPauseTimer.buttonColor = UIColor.ht_peterRiverColor()
        self.resetTimer.buttonColor = UIColor.ht_pomegranateColor()
        self.storeTime.buttonColor = UIColor.ht_greenSeaColor()

        self.viewModel = RPxStopwatchViewModel.new()
        RAC(self.timeLabel, text) = RACObserve(self.viewModel, currentTime)
        RAC(self.flightLogLabel, text) = RACObserve(self.viewModel, flightLog)
        RACObserve(self.viewModel, startPauseTitle).subscribeNext({(startPauseTitle: String) in
                   self.startPauseTimer.setTitle(startPauseTitle, forState: UIControlStateNormal)

        })



        self.startPauseTimer.rac_command = RACCommand(signalBlock: {(_: AnyObject) in            self.viewModel.startOrPause()
            return RACSignal.empty()

        })
        self.resetTimer.rac_command = RACCommand(enabled: RACObserve(self.viewModel, hasDataToSave), signalBlock: {(_: AnyObject) in            self.viewModel.reset()
            return RACSignal.empty()

        })
        self.storeTime.rac_command = RACCommand(enabled: RACObserve(self.viewModel, hasDataToSave), signalBlock: {(_: AnyObject) in            self.viewModel.store()
            self.viewModel.pause()
            self.viewModel.reset()
            return RACSignal.empty()

        })
    }
    */
}

