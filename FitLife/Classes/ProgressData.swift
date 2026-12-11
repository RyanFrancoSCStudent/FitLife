//
//  ProgressData.swift
//  FitLife
//
//  Created by Tucker on 2026-12-11.
//

import Foundation
import UIKit
import SQLite3

class ProgressData: NSObject {
    var dates = NSMutableArray()
    var calories = NSMutableArray()
    
    func loadData() {
        // the database path is kept in the AppDelegate
        let mainDelegate = UIApplication.shared.delegate as! AppDelegate

        dates.removeAllObjects()
        calories.removeAllObjects()
        var db: OpaquePointer? = nil

        if sqlite3_open(mainDelegate.databasePath, &db) == SQLITE_OK {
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
                    dates.insert(day, at: 0)
                    calories.insert(Double(total) ?? 0, at: 0)
                }
                sqlite3_finalize(queryStatement)
            } else {
                print("daily calories SELECT could not be prepared.")
            }
            sqlite3_close(db)
        } else {
            print("unable to open database.")
        }
    }
}

