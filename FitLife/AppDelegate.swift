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
    
           // step 5 - create variables for database below
           var window: UIWindow?
           var databaseName : String? = "FoodDatabase.db"
           var databasePath : String?
           var food : [FoodData] = []

           func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
               // Override point for customization after application launch.
               
               // step 5a - setup the path for where db file will be accessed from
               // want to use ~/Documents folder on phone.
               
               // this method creates an array of directories under ~/Documents
               let documentPaths = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)
              
               // ~/Documents is always at index 0
               let documentsDir = documentPaths[0]
               
               // append filename such that path is ~/Documents/MyDatabase.db
               databasePath = documentsDir.appending("/" + databaseName!)
              
               // step 6
               // move onto creating method checkAndCreateDatabase
               checkAndCreateDatabase()
               
               // step 7
               // move on to creating method readDataFromDatabase
               readDataFromDatabase()
               
               return true
           }
           
           func checkAndCreateDatabase()
           {

           // step 6a create method as follows
           
           // first step is to see if the file already exists at ~/Documents/MyDatabase.db
           // if it exists, do nothing and return
               var success = false
               let fileManager = FileManager.default
               
               success = fileManager.fileExists(atPath: databasePath!)
           
               if success
               {
                   return
               }
           
           // if it doesn't (meaning its a first time load) find location of
           // MyDatabase.db in app file and save the path to it
               let databasePathFromApp = Bundle.main.resourcePath?.appending("/" + databaseName!)
               
           
           // copy file MyDatabase.db from app file into phone at ~/Documents/MyDatabase.db
               try? fileManager.copyItem(atPath: databasePathFromApp!, toPath: databasePath!)
           
           // return to didFinishLaunching (don't forget to call this method there)
           return;
           }
           
           func readDataFromDatabase()
           {
           // now we will retrieve data from database
           // step 7a - empty people array
           food.removeAll()
           
           // step 7b - define sqlite3 object to interact with db
               var db: OpaquePointer? = nil
               
               // step 7c - open connection to db file - this is C code
               if sqlite3_open(self.databasePath, &db) == SQLITE_OK {
                   print("Successfully opened connection to database at \(self.databasePath)")
                   
                   // step 7d - setup query - entries is the table name you created in step 0
                   var queryStatement: OpaquePointer? = nil
                   var queryStatementString : String = "select * from Foods"
                   
                   // step 7e - setup object that will handle data transfer
                   if sqlite3_prepare_v2(db, queryStatementString, -1, &queryStatement, nil) == SQLITE_OK {
                       
                       // step 7f - loop through row by row to extract dat
                       while( sqlite3_step(queryStatement) == SQLITE_ROW ) {
                       
                           // step 7g - extract columns data, convert from char* to NSString
                           // col 0 - id, col 1 = name, col 2 = email, col 3 = food
                           
                           // Retrieve food information from the database
                           let id: Int = Int(sqlite3_column_int(queryStatement, 0))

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

                           // Save retrieved information into FoodData object
                           let data: FoodData = FoodData()

                           data.initWithData(
                            tId: id,
                           tName: name,
                           tCalories: calories,
                            tProtein: protein,
                            tCarbs: carbs,
                           tFat: fat
                           )
                           
                           // Add food object to array
                           food.append(data)

                           // Display retrieved food information
                           print("Query Result:")
                           print("\(id) | \(name) | \(calories) | \(protein) | \(carbs) | \(fat)")
                           
                       }
                       // step 7i - clean up
                       
                       sqlite3_finalize(queryStatement)
                   } else {
                       print("SELECT statement could not be prepared")
                   }
                   
                   
                   // step 7j - close connection
                   // move on to ViewController.swift
                   sqlite3_close(db);

               } else {
                   print("Unable to open database.")
               }
           
           }

           // step 16 - add method to insert new row into database
           // this method will follow a similar approach to readDataFromDatabase
           // but to insert a new row
           func insertIntoDatabase(food : FoodData) -> Bool
           {
               // step 16b - define sqlite3 object to interact with db
               var db: OpaquePointer? = nil
               var returnCode : Bool = true
               
               // step 16c - open connection to db file - this is C code
               if sqlite3_open(self.databasePath, &db) == SQLITE_OK {
                   print("Successfully opened connection to database at \(self.databasePath)")
                   
                   // step 16d - setup query - entries is the table name you created in step 0
                   var insertStatement: OpaquePointer? = nil
                   var insertStatementString: String = "INSERT INTO Foods VALUES(NULL, ?, ?, ?, ?, ?)"
                   
                   // step 16e - setup object that will handle data transfer
                   if sqlite3_prepare_v2(db, insertStatementString, -1, &insertStatement, nil) == SQLITE_OK {
                      
                  
                       let nameStr = food.name! as NSString
                       let caloriesStr = food.calories! as NSString
                       let proteinStr = food.protein! as NSString
                       let carbsStr = food.carbs! as NSString
                       let fatStr = food.fat! as NSString

                       sqlite3_bind_text(insertStatement, 1, nameStr.utf8String, -1, nil)
                       sqlite3_bind_text(insertStatement, 2, caloriesStr.utf8String, -1, nil)
                       sqlite3_bind_text(insertStatement, 3, proteinStr.utf8String, -1, nil)
                       sqlite3_bind_text(insertStatement, 4, carbsStr.utf8String, -1, nil)
                       sqlite3_bind_text(insertStatement, 5, fatStr.utf8String, -1, nil)
                       
                       // step 16g - execute query
                       if sqlite3_step(insertStatement) == SQLITE_DONE {
                           let rowID = sqlite3_last_insert_rowid(db)
                           print("Successfully inserted row. \(rowID)")
                       } else {
                           print("Could not insert row.")
                           returnCode = false
                       }
                       // step 16h - clean up
                       sqlite3_finalize(insertStatement)
                   } else {
                       print("INSERT statement could not be prepared.")
                       returnCode = false
                   }
                   
                   
                   // step 16i - close db connection
                   // move on to ViewController.swift
                   sqlite3_close(db);
                   
               } else {
                   print("Unable to open database.")
                   returnCode = false
               }
               return returnCode
           }

           // MARK: UISceneSession Lifecycle

           func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
               // Called when a new scene session is being created.
               // Use this method to select a configuration to create the new scene with.
               return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
           }

           func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
               // Called when the user discards a scene session.
               // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
               // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
           }

}

