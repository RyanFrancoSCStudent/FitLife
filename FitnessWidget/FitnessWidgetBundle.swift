//
//  FitnessWidgetBundle.swift
//  FitnessWidget
//
//  Created by Nathaniel Abraha on 2026-12-09.
//

import WidgetKit
import SwiftUI

@main
struct FitnessWidgetBundle: WidgetBundle {
    var body: some Widget {
        FitnessWidget()
        FitnessWidgetControl()
        FitnessWidgetLiveActivity()
    }
}
