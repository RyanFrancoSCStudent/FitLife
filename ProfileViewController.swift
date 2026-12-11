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
    let profileKeys: NSArray = ["profileName", "profileAge", "profileHeight", "profileWeight"]
    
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
            let def = UserDefaults.standard
            let values: NSArray = [name, ageField.text ?? "", heightField.text ?? "", weightField.text ?? ""]
            for i in 0..<profileKeys.count {
                def.set(values[i], forKey: profileKeys[i] as! String)
            }
            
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
        let def = UserDefaults.standard
        let fields: NSArray = [nameField!, ageField!, heightField!, weightField!]
        for i in 0..<profileKeys.count {
            let box = fields[i] as! UITextField
            box.text = def.object(forKey: profileKeys[i] as! String) as? String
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
