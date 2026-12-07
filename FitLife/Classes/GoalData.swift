//
//  GoalData.swift
//  FitLife
//
//  Created by Ryan Franco on 2026-12-01.
//

import Foundation

//stores and takes care of users goals.
class GoalData{
    
    //stores weekly goal
    var workoutGoal: String = ""
    
    //stores daily cal goal
    var dailyCalories: Int = 0
    
    //stores weight goal
    var weightGoal: String = ""
    
    //saves goals internally
    func saveData(){
        
        let def = UserDefaults.standard
        
        def.set(dailyCalories, forKey: "dailyCalories")
        
        def.set(workoutGoal, forKey: "workoutGoal")
        
        def.set(weightGoal, forKey: "weightGoal")
        
        
        
        
        
    }
    
    
    
    
    //stores users goals
    func loadData(){
        
        let def = UserDefaults.standard
        
        if let calories = def.object(forKey: "dailyCalories") as? Int{
            dailyCalories = calories
        }
        
        if let workout = def.object(forKey:  "workoutGoal") as? String{
            
            workoutGoal = workout
            
        }
        
        
        if let weight = def.object(forKey: "weightGoal") as? String{
            weightGoal = weight
        }
        
        
    }
    
}
