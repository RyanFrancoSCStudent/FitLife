//
//  SettingData.swift
//  FitLife
//
//  Created by Default User on 12/12/26.
//
import Foundation

// Author: Thomas Agustin

class SettingsData{

    // Default workout duration
    var workoutDuration: Int = 30

    // Save the workout duration
    func saveData(){

        let def = UserDefaults.standard

        def.set(workoutDuration, forKey: "workoutDuration")

    }

    // Load the saved workout duration
    func loadData(){

        let def = UserDefaults.standard

        if let duration = def.object(forKey: "workoutDuration") as? Int{

            workoutDuration = duration

        }

    }

}
