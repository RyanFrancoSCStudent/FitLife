//
//  ViewController.swift
//  FitLife
//
//  Created by Nathaniel Abraha on 2026-11-25.
//
/*
Description:
 This page displays the user's total calories and protein based on selected foods stored in the SQLite database. It also shares the nutrition totals with WidgetKit to update the FitLife home screen widget.
 */


import UIKit
import WidgetKit

class ViewController: UIViewController, UITabBarDelegate {

    @IBOutlet var tabBar: UITabBar!
    @IBOutlet var caloriesLabel: UILabel!
    @IBOutlet var proteinLabel: UILabel!

    // Return to Home using unwind segue
    @IBAction func unwindToHome(_ segue: UIStoryboardSegue) {
        updateHomeLabels()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        tabBar.delegate = self
        updateHomeLabels()
    }
    
    
    //opens the selected page from the tab bar
    func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) {

        if item.tag == 0
        {
            performSegue(withIdentifier: "showSettings", sender: self)
        }
        else if item.tag == 1
                    
        {
            performSegue(withIdentifier: "showProfile", sender: self)
        }

        tabBar.selectedItem = nil
        
}
    

    // Update Home nutrition labels
    func updateHomeLabels() {
        // Accessing AppDelegate object
        let mainDelegate = UIApplication.shared.delegate as! AppDelegate
        // Dispaly
        mainDelegate.readSelectedFoodsFromDatabase()
        let totals = mainDelegate.calculateNutritionTotals()
        caloriesLabel.text = "\(String(format: "%.1f", totals.calories)) Cals"
        proteinLabel.text = "\(String(format: "%.1f", totals.protein)) g"
        
        // Share nutrition data with WidgetKit
         let sharedDefaults = UserDefaults(suiteName: "group.FitLife")
         sharedDefaults?.set(totals.calories, forKey: "calories")
         sharedDefaults?.set(totals.protein, forKey: "protein")
         // Refresh widget
         WidgetCenter.shared.reloadAllTimelines()
    }
}
