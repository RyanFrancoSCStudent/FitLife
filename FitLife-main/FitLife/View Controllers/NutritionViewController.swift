//
//  NutritionViewController.swift
//  FitLife
//
//  Created by Nathaniel Abraha on 2026-11-29.
//
/*
 Discription:
 This page retrieves selected foods from the SQLite database and calculates and displays the user's total calories, carbohydrates, protein, and fat.
 */
import UIKit

class NutritionViewController: UIViewController {

    @IBOutlet var caloriesLabel: UILabel!
    @IBOutlet var carbsLabel: UILabel!
    @IBOutlet var proteinLabel: UILabel!
    @IBOutlet var fatLabel: UILabel!
    
    // Temporay storage and accessing AppDelegate object
    let mainDelegate = UIApplication.shared.delegate as! AppDelegate
    var selectedFoods: [FoodData] = []


    override func viewDidLoad() {
        super.viewDidLoad()
        viewNutritionLabel()
    }

    
    // Update received data to labels
    func viewNutritionLabel() {
        // Retrieve and copy selected foods from the database into selectedFoods array
        mainDelegate.readSelectedFoodsFromDatabase()
        selectedFoods = mainDelegate.selectedFood
        
        // Display
        print("\n+Nutrition foods received from SQLite: \(selectedFoods.count)\n")
        let totals = mainDelegate.calculateNutritionTotals()
        caloriesLabel.text = "\(String(format: "%.1f", totals.calories)) Cals"
        proteinLabel.text = "\(String(format: "%.1f", totals.protein)) g"
        carbsLabel.text = "\(String(format: "%.1f", totals.carbs)) g"
        fatLabel.text = "\(String(format: "%.1f", totals.fat)) g"
    }
}
