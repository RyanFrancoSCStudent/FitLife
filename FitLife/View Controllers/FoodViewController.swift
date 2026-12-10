//
//  FoodTableViewController.swift
//  FitLife
//
//  Created by Nathaniel Abraha on 2026-12-02.
//
/*
 Description:
 This page displays available foods from the SQLite database in a table view, allowing users to select foods using switches. Users can view each food's nutritional information, including calories, protein, carbohydrates, and fat, before saving their selected foods to the database.
 */
import UIKit

class FoodViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet var addButton: UIButton!
    @IBOutlet var addedLabel: UILabel!
    @IBOutlet var tableView: UITableView!
    
    // Temporary storage & accessing AppDelegate object
    let mainDelegate = UIApplication.shared.delegate as! AppDelegate
    var selectedFoods: [FoodData] = []
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        mainDelegate.readDataFromDatabase()
        tableView.delegate = self
        tableView.dataSource = self
        tableView.reloadData()
    }
    
    //
    @IBAction func addSelectedFoods(_ sender: UIButton) {
        print("\n+Saving selected foods to SQLite: \(selectedFoods.count) items")

        for food in selectedFoods {
            
            if let foodId = food.id {
                mainDelegate.insertSelectedFood(foodId: foodId)
                print("     ↓ Saved: \(food.name ?? "Unknown Food")")
            } else {
                print("Food ID is missing.")
            }
        }
        navigationController?.popViewController(animated: true)
        addedLabel.text = "•"
        addedLabel.font = .systemFont(ofSize: 47, weight: .bold)
        addedLabel.textColor = .systemGreen
    }
    
    
    
    // Switch function
    @objc func switchChanged(_ sender: UISwitch) {

        let rowNum = sender.tag
        if sender.isOn {
            selectedFoods.append(mainDelegate.food[rowNum])
        } else {
            selectedFoods.removeAll { $0.id == mainDelegate.food[rowNum].id }
        }
    }
    


    // What goes in each cell
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let tableCell = tableView.dequeueReusableCell(withIdentifier: "foodcell", for: indexPath) as! FoodCell
        let rowNum = indexPath.row

        // Display food name and calories on cell
        tableCell.nameLabel.text = mainDelegate.food[rowNum].name ?? "Unknown Food"
        let calories = mainDelegate.food[rowNum].calories ?? "non"
        tableCell.caloriesLabel.text = "\(calories) Cals"
    
        // Display the food image
        let foodName = mainDelegate.food[rowNum].name ?? ""
        
        if let imageView = tableCell.foodImageView {
            if foodName == "Chicken Breast" {
                let image = UIImage(named: "Chicken-breast")
                //print("Image Working:", image != nil)
                
                imageView.image = image
            }
            
            else if foodName == "Steak" {
                imageView.image = UIImage(named: "Steak")
            }
            else if foodName == "White Rice" {
                imageView.image = UIImage(named: "Rice")
            }
            else if foodName == "Pasta" {
                imageView.image = UIImage(named: "Pasta")
            }
        } else {
            print("Error: foodImageView is not connected")
        }

        tableCell.foodSwitch.isOn = selectedFoods.contains {
            $0.id == mainDelegate.food[rowNum].id
        }

        tableCell.foodSwitch.tag = indexPath.row
        tableCell.foodSwitch.removeTarget(self, action: #selector(switchChanged), for: .valueChanged)
        tableCell.foodSwitch.addTarget(self, action: #selector(switchChanged),for: .valueChanged)
        
        return tableCell
    }

    // Display details when a cell is pressed
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        let rowNum = indexPath.row
        let food = mainDelegate.food[rowNum]

        let alertController = UIAlertController(
            title: food.name ?? "Unknown Food",
            message: """
            Calories: \(food.calories ?? "none") cals
            Protein: \(food.protein ?? "none") g
            Carbs: \(food.carbs ?? "none") g
            Fat: \(food.fat ?? "none") g
            """, preferredStyle: .alert
        )
        let cancelAction = UIAlertAction(title: "Ok", style: .cancel, handler: nil)

        alertController.addAction(cancelAction)
        present(alertController, animated: true)
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    
    
    // How many rows should appear
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return mainDelegate.food.count
    }

    // How thick each cell is
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 90
    }
}
