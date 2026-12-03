//
//  MealsData.swift
//  FitLife
//
//  Created by Nathaniel Abraha on 2026-12-02.
//

import UIKit

class FoodData: NSObject {
    var id :Int?
    var name:String?
    var calories:String?
    var protein:String?
    var carbs:String?
    var fat:String?
    
    func initWithData(tId i: Int, tName n: String,
                      tCalories c: String, tProtein p: String,
                      tCarbs carb: String, tFat f: String) {

        id = i
        name = n
        calories = c
        protein = p
        carbs = carb
        fat = f
    }
}
