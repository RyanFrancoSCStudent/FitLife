//
//  FoodTableViewController.swift
//  FitLife
//
//  Created by Nathaniel Abraha on 2026-12-02.
//

import UIKit

class FoodViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {

    // step 11 instantiate app delegate object, we will need it throughout the class.
    let mainDelegate = UIApplication.shared.delegate as! AppDelegate
    
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        mainDelegate.readDataFromDatabase()

        tableView.delegate = self
        tableView.dataSource = self

        tableView.reloadData()
    }

    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
        // Dispose of any resources that can be recreated.
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        print("Number of foods: \(mainDelegate.food.count)")
        return mainDelegate.food.count
    }

    // step 12b - how thick each cell is
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 90
    }
    
    // step 12c - what should go in each cell
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let tableCell = tableView.dequeueReusableCell(withIdentifier: "foodcell") as! FoodCell

        let rowNum = indexPath.row

        tableCell.nameLabel.text = mainDelegate.food[rowNum].name

        tableCell.caloriesLabel.text = "Calories: \(mainDelegate.food[rowNum].calories!) | Protein: \(mainDelegate.food[rowNum].protein!)g"

        return tableCell
    }
    
    // step 12d - what should happen when you press on a cell
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let rowNum = indexPath.row

        let alertController = UIAlertController(
            title: mainDelegate.food[rowNum].name,
            message: """
            Calories: \(mainDelegate.food[rowNum].calories!)
            Protein: \(mainDelegate.food[rowNum].protein!)
            Carbs: \(mainDelegate.food[rowNum].carbs!)
            Fat: \(mainDelegate.food[rowNum].fat!)
            """,
            preferredStyle: .alert
        )
        
        let cancelAction = UIAlertAction(title: "Ok", style: .cancel, handler: nil)
        
        alertController.addAction(cancelAction)
        present(alertController, animated: true)
        
        // move on to PickerViewController.swift
    }
    
}

