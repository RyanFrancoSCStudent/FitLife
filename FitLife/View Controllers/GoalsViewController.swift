//
//  GoalsViewController.swift
//  FitLife
//
//  Created by Ryan Franco on 2026-11-30.
//

import UIKit
import SwiftUI
import AVFoundation

//goals page and user goal pickers with sound
class GoalsViewController: UIViewController, UIPickerViewDataSource, UIPickerViewDelegate{
    
    //stores calorie input
    @IBOutlet var calorieTextField: UITextField!
    
    //stores goal selection
    @IBOutlet var workoutPicker: UIPickerView!
    
    
    //displays the view for the chart
    @IBOutlet var chartView: UIView!
    
    //stores weight goal
    @IBOutlet var weightPicker: UIPickerView!
    
    
    //list for workout goals
    var workoutGoals = ["1 per week", "2 per week", "3 per week", "4 per week", "5 per  week", "6 per week", "7 per week"]
    
    //list for weight goals
    var weightGoals = ["Lose weight", "Maintain weight", "Gain weight"]
    
    //stores the selected goals
    var goalData = GoalData()
    
    //stores the chart controller
    var chartController: UIHostingController<CalChart>?
    
    
    //stores audio plater for the confirmation sound
    var audPlayer: AVAudioPlayer? 
    
    //returns number of picker components
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
        
    }
    
    //plays the sound confirmation when the goal is saved
    func playSound(){
        let soundURL = Bundle.main.path(forResource: "pokemon-advance-ding", ofType: "mp3" )
        let url = URL(fileURLWithPath: soundURL!)

        
           audPlayer = try! AVAudioPlayer.init(contentsOf: url )
        
           audPlayer?.currentTime = 0
        
           audPlayer?.volume = 0.5
          
        audPlayer?.numberOfLoops = 0
           
        
        audPlayer?.play()
    }
    
    //returns number of goals for each picker
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView == workoutPicker{
            return workoutGoals.count
        }else {
            return weightGoals.count
        }
        
    }
    //returns goals for row by row
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        
        
        
        if pickerView == workoutPicker{
            return workoutGoals[row]
            
        }else{
            return weightGoals[row]
            
        }
        
    }
    
    
    //saves the users goals
    @IBAction func saveGoal(_ sender: UIButton){
        
        let calories = Int(calorieTextField.text ?? "") ?? 0
        
        let workout = workoutPicker.selectedRow(inComponent: 0)
        
        let weight = weightPicker.selectedRow(inComponent: 0)
        
        //checks for invalid goals from being sent to db
        if calories > 0 {
            
            goalData.dailyCalories = calories
            
            goalData.workoutGoal = workoutGoals[workout]
            
            
            
            
            goalData.weightGoal = weightGoals[weight]
            
            
            goalData.saveData()
            displayTheChart()
            
            //plays sound when saved
            playSound()
            
            
            
            let alert = UIAlertController(title: "Goals saved", message: "your goals successfully saved", preferredStyle: .alert)
            
            alert.addAction(UIAlertAction(title: "Ok", style: .default))
            
            self.present(alert, animated: true)
            
        }
        else{
            
            let alert = UIAlertController(title: "invaild", message: "please enter vaild  goals", preferredStyle: .alert)
            
            alert.addAction(UIAlertAction(title: "Ok", style: .default))
            
            
            self.present(alert,animated: true)
        }
        
        
        
        
    }
        
    //displays the calories chart
    func displayTheChart(){
        let def = UserDefaults.standard
        
        
        let est = def.integer(forKey: "estimatedCalories")
        
        let chart = CalChart(estimatedCalories: est,
                             dailyCalories: goalData.dailyCalories)
        
        
        //updates the chart and doesnt create dupes
        if let controller = chartController{
            controller.rootView = chart
            
        }else {
            let controller = UIHostingController(rootView: chart)
            
            
            
            addChild(controller)
            
            controller.view.frame = chartView.bounds
            
            
            chartView.addSubview(controller.view)
            
            controller.didMove(toParent: self)
            
            chartController = controller
            
            
        }
    }
   
    
    //runs when application starts
    override func viewDidLoad() {
        super.viewDidLoad()
        
        workoutPicker.delegate = self
        workoutPicker.dataSource = self
        
        weightPicker.delegate = self
        weightPicker.dataSource = self
        
        goalData.loadData()
        
        displayTheChart()
        
        
        //display saved goals
        if goalData.dailyCalories > 0 {
            calorieTextField.text = String(goalData.dailyCalories
            )
        }
        
        if let row = workoutGoals.firstIndex(of: goalData.workoutGoal) {
            workoutPicker.selectRow(row, inComponent: 0, animated: false)
            
            
        }
        
        
        if let row = weightGoals.firstIndex(of: goalData.weightGoal){
            weightPicker.selectRow(row, inComponent: 0, animated: false)
        }
        
    }
}
 
