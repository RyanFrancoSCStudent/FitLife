//
//  ProfileViewController.swift
//  FitLife
//
//  Created by Tucker on 2026-12-01.
//

import UIKit

class ProfileViewController: UIViewController {

    @IBOutlet var nameField: UITextField!
    @IBOutlet var ageField: UITextField!
    @IBOutlet var heightField: UITextField!
    @IBOutlet var weightField: UITextField!
    @IBOutlet var goalsLabel: UILabel!
    
    // save button for profile info
    @IBAction func saveProfile(_ sender: UIButton) {
        let name = nameField.text ?? ""
        
        // don't save without a name
        if name == "" {
            let alert = UIAlertController(title: "Invalid", message: "Please enter your name", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Ok", style: .default))
            self.present(alert, animated: true)
        }
        else {
            let profile = ProfileData()
            profile.name = name
            profile.age = ageField.text ?? ""
            profile.height = heightField.text ?? ""
            profile.weight = weightField.text ?? ""
            profile.saveData()
            
            // hide the keyboard
            nameField.resignFirstResponder()
            ageField.resignFirstResponder()
            heightField.resignFirstResponder()
            weightField.resignFirstResponder()
            
            let alert = UIAlertController(title: "Profile saved", message: "Your profile was saved", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Ok", style: .default))
            self.present(alert, animated: true)
        }
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        // show the saved profile
        let profile = ProfileData()
        profile.loadData()
        let fields: NSArray = [nameField!, ageField!, heightField!, weightField!]
        let values: NSArray = [profile.name, profile.age, profile.height, profile.weight]
        for i in 0..<fields.count {
            let box = fields[i] as! UITextField
            box.text = values[i] as? String
        }

        // show the goals from the goals page
        let goalData = GoalData()
        goalData.loadData()
        goalsLabel.text = "Daily calories: \(goalData.dailyCalories)\nWorkout: \(goalData.workoutGoal)\nWeight goal: \(goalData.weightGoal)"
}
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
