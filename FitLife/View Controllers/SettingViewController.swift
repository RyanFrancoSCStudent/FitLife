//
//  SettingViewController.swift
//  FitLife
//
//  Created by Default User on 12/12/26.
//
import UIKit

// Author: Thomas Agustin

class SettingsViewController: UIViewController {

    @IBOutlet var slDuration : UISlider!
    @IBOutlet var lblDuration : UILabel!

    var settingsData = SettingsData()

    override func viewDidLoad() {
        super.viewDidLoad()

        settingsData.loadData()

        slDuration.value = Float(settingsData.workoutDuration)

        updateLabel()
    }

    // Update the duration when the slider moves
    @IBAction func sliderValueChanged(_ sender : Any)
    {
        updateLabel()
    }

    // Display the selected duration
    func updateLabel()
    {
        let duration = slDuration.value;
        let strDuration = String(format: "%.0f", duration)
        lblDuration.text = strDuration

    }

    // Save the workout settings
    @IBAction func saveSettings(_ sender: UIButton){

        settingsData.workoutDuration = Int(slDuration.value)

        settingsData.saveData()

        // Vibrate when settings are saved
        let feedback = UIImpactFeedbackGenerator(style: .medium)
        feedback.impactOccurred()

    }

}
