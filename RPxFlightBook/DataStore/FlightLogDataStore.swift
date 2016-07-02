//
// Created by Anton Matosov on 7/2/16.
// Copyright (c) 2016 RPxCopter Team. All rights reserved.
//

import Foundation

protocol FlightLogDataStore {
    func fetchAllRecords()
    func pupulateWithTestData()
}
