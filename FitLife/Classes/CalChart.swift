//
//  CalChart.swift
//  FitLife
//
//  Created by Ryan Franco on 2026-12-01.
//

import Foundation
import SwiftUI
import Charts

//used swift ui and structs need to use SwiftUI for charts
//struct is a value type instead of a reference type
//displays estimated cals
struct CalChart: View{
    
    //stores the estimated cals
    var estimatedCalories: Int = 0
    
    //holds daily calories
    var dailyCalories : Int
    
    //displays the calorie comparison chart
    var body: some View{
        
        
        Chart {
            BarMark( x: .value("Type", "Estimated"), y: .value("Calories", estimatedCalories)).foregroundStyle(.blue)
            
            BarMark(x: .value("type", "Goal"), y: .value("calories", dailyCalories)).foregroundStyle(.green)
            
                
            
        
            
        }
    }
    
    
    
    
    
    
}
