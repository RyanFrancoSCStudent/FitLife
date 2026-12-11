//
//  AppDelegate.swift
//  FitLife
//
//  Created by Nathaniel Abraha on 2026-11-25.
//

import UIKit
import SQLite3

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    // Database variables
    var window: UIWindow?
    var databaseName: String? = "FoodDatabase.db"
    var databasePath: String?

    // Store foods & selected foods from database
    var food: [FoodData] = []
    var selectedFood: [FoodData] = []
    
    // calories/day for the progress page
    var dailyDates: [String] = []
    var dailyCalories: [Double] = []

    
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

        // Setup database path
        let documentPaths = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask,true)
        let documentsDir = documentPaths[0]
        
        databasePath = documentsDir.appending("/" + databaseName!)
        checkAndCreateDatabase()
        readDataFromDatabase()
        return true
    }

    
    
    // Device directory to database
    func checkAndCreateDatabase() {
        let fileManager = FileManager.default
        
        // Check whether database already exists
        if fileManager.fileExists(atPath: databasePath!) {
            return
        }
        // Find database inside app bundle
        let databasePathFromApp = Bundle.main.resourcePath?.appending("/" + databaseName!)
        
        // Copy database into Documents folder
        try? fileManager.copyItem(atPath: databasePathFromApp!, toPath: databasePath!)
    }

    
    
    // Read Foods Table
    func readDataFromDatabase() {
        
        // Empty existing food array
        food.removeAll()
        var db: OpaquePointer? = nil
        
        // Open database
        if sqlite3_open(self.databasePath, &db) == SQLITE_OK {
            print("+Successfully opened Food database. ")

            var queryStatement: OpaquePointer? = nil
            let queryStatementString: String = "SELECT * FROM Foods"

            // Prepare SQL query
            if sqlite3_prepare_v2(db, queryStatementString, -1, &queryStatement, nil) == SQLITE_OK {

                // Retrieve each row
                print("+Food Retrieved:")
                while sqlite3_step(queryStatement) == SQLITE_ROW {

                    let id = Int(sqlite3_column_int(queryStatement, 0))
                    let cname = sqlite3_column_text(queryStatement, 1)
                    let ccalories = sqlite3_column_text(queryStatement, 2)
                    let cprotein = sqlite3_column_text(queryStatement, 3)
                    let ccarbs = sqlite3_column_text(queryStatement, 4)
                    let cfat = sqlite3_column_text(queryStatement, 5)

                    // Convert database values into Strings
                    let name = String(cString: cname!)
                    let calories = String(cString: ccalories!)
                    let protein = String(cString: cprotein!)
                    let carbs = String(cString: ccarbs!)
                    let fat = String(cString: cfat!)

                    // Create FoodData object
                    let data: FoodData = FoodData()
                    data.initWithData(
                        tId: id,
                        tName: name,
                        tCalories: calories,
                        tProtein: protein,
                        tCarbs: carbs,
                        tFat: fat
                    )

                    // Add food to array
                    food.append(data)
                    print("\(id) | \(name) | \(calories) | \(protein) | \(carbs) | \(fat)")
                }
                print("------------------------------------")

                // Clean up
                sqlite3_finalize(queryStatement)
            } else {
                print("SELECT statement could not be prepared")
            }
            // Close database
            sqlite3_close(db)
        } else {
            print("Unable to open database.")
        }
    }

    

    // Insert New Food into Foods Table
    func insertIntoDatabase(food: FoodData) -> Bool {
        
        var db: OpaquePointer? = nil
        var returnCode: Bool = true

        // Open database
        if sqlite3_open(self.databasePath, &db) == SQLITE_OK {
            print("Successfully opened connection to database at \(self.databasePath!)")

            var insertStatement: OpaquePointer? = nil
            let insertStatementString: String = "INSERT INTO Foods VALUES(NULL, ?, ?, ?, ?, ?)"

            // Prepare SQL query
            if sqlite3_prepare_v2(db, insertStatementString, -1, &insertStatement, nil) == SQLITE_OK {
                let nameStr = food.name! as NSString
                let caloriesStr = food.calories! as NSString
                let proteinStr = food.protein! as NSString
                let carbsStr = food.carbs! as NSString
                let fatStr = food.fat! as NSString

                // Bind values to SQL query
                sqlite3_bind_text(insertStatement, 1, nameStr.utf8String, -1, nil)
                sqlite3_bind_text(insertStatement, 2, caloriesStr.utf8String, -1, nil)
                sqlite3_bind_text(insertStatement, 3, proteinStr.utf8String, -1, nil)
                sqlite3_bind_text(insertStatement, 4, carbsStr.utf8String, -1, nil)
                sqlite3_bind_text(insertStatement, 5, fatStr.utf8String, -1, nil)

                // Execute INSERT
                if sqlite3_step(insertStatement) == SQLITE_DONE {
                    let rowID = sqlite3_last_insert_rowid(db)
                    print("Successfully inserted row. \(rowID)")
                } else {
                    print("Could not insert row.")
                    returnCode = false
                }

                // Clean up
                sqlite3_finalize(insertStatement)
            } else {
                print("Insert statement could not be prepared.")
                returnCode = false
            }

            // Close database
            sqlite3_close(db)
        } else {
            print("Unable to open database.")
            returnCode = false
        }
        return returnCode
    }
    
    
    
    // Read SelectedFoods Table
    func readSelectedFoodsFromDatabase() {
        
        // Empty existing selected food array
        selectedFood.removeAll()
        var db: OpaquePointer? = nil
        
        print("\n+Successfully opened SelectedFoods database.")
        print("+Saved selected Food Retrieved:")
        // Open database
        if sqlite3_open(self.databasePath, &db) == SQLITE_OK {
            
            var queryStatement: OpaquePointer? = nil
            let queryStatementString: String =
            """
            SELECT Foods.Id, Foods.Name, Foods.Calories, Foods.Protein, Foods.Carbs, Foods.Fat, SelectedFoods.DateAdded
            FROM SelectedFoods
            INNER JOIN Foods ON SelectedFoods.FoodId = Foods.Id
            """

            // Prepare SQL query
            if sqlite3_prepare_v2(db, queryStatementString, -1, &queryStatement, nil) == SQLITE_OK {

                // Retrieve first row
                var result = sqlite3_step(queryStatement)

                // Loop through selected foods
                while result == SQLITE_ROW {
                    let id = Int(sqlite3_column_int(queryStatement, 0))
                    let name = String(cString: sqlite3_column_text(queryStatement, 1)!)
                    let calories = String(cString: sqlite3_column_text(queryStatement, 2)!)
                    let protein = String(cString: sqlite3_column_text(queryStatement, 3)!)
                    let carbs = String(cString: sqlite3_column_text(queryStatement, 4)!)
                    let fat = String(cString: sqlite3_column_text(queryStatement, 5)!)
                    let dateAdded = String(cString: sqlite3_column_text(queryStatement, 6)!)

                    // Create FoodData object
                    let data: FoodData = FoodData()
                    data.initWithData(
                        tId: id,
                        tName: name,
                        tCalories: calories,
                        tProtein: protein,
                        tCarbs: carbs,
                        tFat: fat
                    )
                    // Add to selected food array
                    selectedFood.append(data)
                    print("\(id) | \(name) | \(calories) | \(protein) | \(carbs) | \(fat) | \(dateAdded)")

                    // Move to next row
                    result = sqlite3_step(queryStatement)
                }
                
                if result != SQLITE_DONE {
                    print("Error retrieving selected foods.")
                }

                // Clean up
                sqlite3_finalize(queryStatement)
            } else {
                print("SELECT statement could not be prepared.")
            }
            print("------------------------------------")

            // Close database
            sqlite3_close(db)
        } else {
            print("Unable to open SelectedFoods database.")
        }
    }



    // Insert Selected Food
    func insertSelectedFood(foodId: Int) {

        var db: OpaquePointer? = nil
        // Open database
        if sqlite3_open(self.databasePath, &db) == SQLITE_OK {
            let queryStatementString: String =
            """
            INSERT INTO SelectedFoods (FoodId, DateAdded)
            VALUES (?, datetime('now'))
            """

            var queryStatement: OpaquePointer? = nil
            // Prepare SQL query
            if sqlite3_prepare_v2(db, queryStatementString, -1, &queryStatement, nil) == SQLITE_OK {

                // Insert selected food ID
                sqlite3_bind_int(queryStatement, 1, Int32(foodId))

                // Execute INSERT
                if sqlite3_step(queryStatement) == SQLITE_DONE {
                } else {
                    print("Could not insert selected food.")
                }

                // Clean up
                sqlite3_finalize(queryStatement)
            } else {
                print("INSERT statement could not be prepared.")
            }

            // Close database
            sqlite3_close(db)
        } else {
            print("Unable to open database.")
        }
    }


    // read the last 7 days of calories
    func readDailyCaloriesFromDatabase() {

        dailyDates.removeAll()
        dailyCalories.removeAll()
        var db: OpaquePointer? = nil

        if sqlite3_open(self.databasePath, &db) == SQLITE_OK {
            var queryStatement: OpaquePointer? = nil
            let queryStatementString: String =
            """
            SELECT date(SelectedFoods.DateAdded), SUM(Foods.Calories)
            FROM SelectedFoods
            INNER JOIN Foods ON SelectedFoods.FoodId = Foods.Id
            GROUP BY date(SelectedFoods.DateAdded)
            ORDER BY date(SelectedFoods.DateAdded) DESC
            LIMIT 7
            """

            if sqlite3_prepare_v2(db, queryStatementString, -1, &queryStatement, nil) == SQLITE_OK {
                while sqlite3_step(queryStatement) == SQLITE_ROW {
                    let day = String(cString: sqlite3_column_text(queryStatement, 0)!)
                    let total = String(cString: sqlite3_column_text(queryStatement, 1)!)

                    // newest day comes first, so insert at the front to get oldest first
                    dailyDates.insert(day, at: 0)
                    dailyCalories.insert(Double(total) ?? 0, at: 0)
                }
                sqlite3_finalize(queryStatement)
            } else {
                print("Daily calories SELECT could not be prepared.")
            }
            sqlite3_close(db)
        } else {
            print("Unable to open database.")
        }
    }
    
    // Total Calculation function
    func calculateNutritionTotals() -> (calories: Double, protein: Double, carbs: Double, fat: Double) {
        let totalCalories = selectedFood.reduce(0.0) {
            $0 + (Double($1.calories ?? "0") ?? 0)
        }
        let totalProtein = selectedFood.reduce(0.0) {
            $0 + (Double($1.protein ?? "0") ?? 0)
        }
        let totalCarbs = selectedFood.reduce(0.0) {
            $0 + (Double($1.carbs ?? "0") ?? 0)
        }
        let totalFat = selectedFood.reduce(0.0) {
            $0 + (Double($1.fat ?? "0") ?? 0)
        }
        return (totalCalories, totalProtein, totalCarbs, totalFat)
    }
    
    
    
    // MARK: UISceneSession Lifecycle
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {

        return UISceneConfiguration(
            name: "Default Configuration",
            sessionRole: connectingSceneSession.role
        )
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
    }
}
