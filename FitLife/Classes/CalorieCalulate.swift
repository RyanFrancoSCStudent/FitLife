//
//  CalorieCalulate.swift
//  FitLife
//
//  Created by Ryan Franco on 2026-11-27.
//

import Foundation
//class does calculation for calries
class CalorieCalulate{
    
    //Stores the multipliers for each activity level
       var activityMultipliers: NSDictionary =
    [
           0: 1.2,
           1: 1.375,
           2: 1.55,
           3: 1.725,
           4: 1.9
       ]

       //passes the text field data
       func calculateCalories(weight: Double, height: Double, activity: Int) -> Double {

           if weight > 0 && height > 0 {

               //gets the multiplier based onb the activity level
               let multiplier = activityMultipliers[activity]  as? Double ?? 1.2

               return (10 * weight + 6.2 * height) * multiplier
           }

           return 0
       }
}
