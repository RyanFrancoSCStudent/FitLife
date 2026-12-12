//
//  WorkoutViewController.swift
//  FitLife
//
//  Created by Default User on 12/12/26.
//

import UIKit

// Author: Thomas Agustin

class WorkoutViewController: UIViewController {

    // Workout outlets
    @IBOutlet var segWorkout : UISegmentedControl!
    @IBOutlet var lblExercises : UILabel!
    @IBOutlet var lblDuration : UILabel!

    var workoutData = WorkoutData()
    var settingsData = SettingsData()

    override func viewDidLoad() {
        super.viewDidLoad()

        settingsData.loadData()

        lblDuration.text = String(settingsData.workoutDuration)

        updateWorkout()
    }

    // Update when the workout changes
    @IBAction func workoutChanged(_ sender : Any)
    {
        updateWorkout()
    }

    // Display the selected workout
    func updateWorkout()
    {
        let workout = segWorkout.selectedSegmentIndex;

        if(workout == 0)
        {
            lblExercises.text = workoutData.workouts["Push"]
        }
        else if(workout == 1)
        {
            lblExercises.text = workoutData.workouts["Pull"]
        }
        else
        {
            lblExercises.text = workoutData.workouts["Legs"]
        }
    }

}
