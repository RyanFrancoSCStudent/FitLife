//
//  FoodTableViewController.swift
//  FitLife
//
//  Created by Nathaniel Abraha on 2026-12-02.
//

import UIKit

class FoodViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

   
    // step 11 - instantiate AppDelegate object
    let mainDelegate = UIApplication.shared.delegate as! AppDelegate
    
    @IBOutlet var addButton: UIButton!
    @IBOutlet var addedLabel: UILabel!
    @IBOutlet var tableView: UITableView!
    
    // Temporary storage
    var selectedFoods: [FoodData] = []
    var onFoodsSelected: (([FoodData]) -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        mainDelegate.readDataFromDatabase()

        tableView.delegate = self
        tableView.dataSource = self

        tableView.reloadData()
    }
    
    

    @IBAction func addSelectedFoods(_ sender: UIButton) {

        // Print selected food details
        print("Sending foods: \(selectedFoods.count)")

        for food in selectedFoods {
            print("""
            Selected Food: \(food.name ?? "N/A")
            Calories: \(food.calories ?? "N/A")
            Protein: \(food.protein ?? "N/A")
            Carbs: \(food.carbs ?? "N/A")
            Fat: \(food.fat ?? "N/A")
            -------------------------
            """)
        }

        onFoodsSelected?(selectedFoods)

        navigationController?.popViewController(animated: true)
        
        addedLabel.text = "•"
        addedLabel.font = .systemFont(ofSize: 47, weight: .bold)
        addedLabel.textColor = .systemGreen
        print("Foods added successfully")
    }
    

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()

        // Dispose of any resources that can be recreated.
    }

    // step 12a - how many rows should appear
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return mainDelegate.food.count
    }

    // step 12b - how thick each cell is
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 90
    }

    // What goes in each cell
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let tableCell = tableView.dequeueReusableCell(withIdentifier: "foodcell", for: indexPath) as! FoodCell
        let rowNum = indexPath.row

        // Display food name
        tableCell.nameLabel.text = mainDelegate.food[rowNum].name ?? "Unknown Food"

        // Display calories on the front of the cell
        let calories = mainDelegate.food[rowNum].calories ?? "N/A"

        tableCell.caloriesLabel.text = "\(calories) Cals"
    
        // Display the corresponding food image
        let foodName = mainDelegate.food[rowNum].name ?? ""
        if let imageView = tableCell.foodImageView {

            if foodName == "Chicken Breast" {
                let image = UIImage(named: "Chicken-breast")

                print("Image Working:", image != nil)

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
            print("ERROR: foodImageView is not connected")
        }

        tableCell.foodSwitch.isOn = selectedFoods.contains {
            $0.id == mainDelegate.food[rowNum].id
        }

        tableCell.foodSwitch.tag = indexPath.row

        tableCell.foodSwitch.removeTarget(
            self,
            action: #selector(switchChanged),
            for: .valueChanged
        )

        tableCell.foodSwitch.addTarget(
            self,
            action: #selector(switchChanged),
            for: .valueChanged
        )
        
        return tableCell
    }
    
    
    @objc func switchChanged(_ sender: UISwitch) {

        let rowNum = sender.tag

        if sender.isOn {
            selectedFoods.append(mainDelegate.food[rowNum])
        }
        else {
            selectedFoods.removeAll { $0.id == mainDelegate.food[rowNum].id }
        }

    }

    // step 12d - what should happen when you press on a cell
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        let rowNum = indexPath.row

        let food = mainDelegate.food[rowNum]

        let alertController = UIAlertController(
            title: food.name ?? "Unknown Food",
            message: """
            Calories: \(food.calories ?? "N/A")
            Protein: \(food.protein ?? "N/A")
            Carbs: \(food.carbs ?? "N/A")
            Fat: \(food.fat ?? "N/A")
            """,
            preferredStyle: .alert
        )

        let cancelAction = UIAlertAction(title: "Ok", style: .cancel, handler: nil)

        alertController.addAction(cancelAction)

        present(alertController, animated: true)

        tableView.deselectRow(at: indexPath, animated: true)
    }
    
}



