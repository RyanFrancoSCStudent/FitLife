//
//  NutritionViewController.swift
//  FitLife
//
//  Created by Nathaniel Abraha on 2026-11-29.
//

import UIKit

class NutritionViewController: UIViewController {

    @IBOutlet var caloriesLabel: UILabel!
    @IBOutlet var carbsLabel: UILabel!
    @IBOutlet var proteinLabel: UILabel!
    @IBOutlet var fatLabel: UILabel!

    // Temporary storage
    var selectedFoods: [FoodData] = []

    override func viewDidLoad() {
        super.viewDidLoad()

    }
    
    // Temporary connection storage
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {

        print("Prepare segue fired")

        let foodVC = segue.destination as? FoodViewController

        foodVC?.onFoodsSelected = { [weak self] foods in
            self?.receiveSelectedFoods(foods)
        }
    }
    
    
    func receiveSelectedFoods(_ foods: [FoodData]) {
        selectedFoods = foods
        print("Received foods: \(selectedFoods.count)")

        for food in selectedFoods {
            print("Received: \(food.name ?? "N/A")")
        }

        // Update nutrition labels after receiving the data
        updateNutritionLabels()
    }
    
    func updateNutritionLabels() {

        let totalCalories = selectedFoods.reduce(0.0) {
            $0 + (Double($1.calories ?? "0") ?? 0)
        }

        let totalCarbs = selectedFoods.reduce(0.0) {
            $0 + (Double($1.carbs ?? "0") ?? 0)
        }

        let totalProtein = selectedFoods.reduce(0.0) {
            $0 + (Double($1.protein ?? "0") ?? 0)
        }

        let totalFat = selectedFoods.reduce(0.0) {
            $0 + (Double($1.fat ?? "0") ?? 0)
        }

        caloriesLabel.text = "\(totalCalories) Cals"
        carbsLabel.text = "\(totalCarbs) g"
        proteinLabel.text = "\(totalProtein) g"
        fatLabel.text = "\(totalFat) g"
    }
}
