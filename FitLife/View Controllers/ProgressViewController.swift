//
//  ProgressViewController.swift
//  FitLife
//
//  Created by Tucker on 2026-12-01.
//

import UIKit
import DGCharts

class ProgressViewController: UIViewController {
    
    @IBOutlet var chartView: BarChartView!

    override func viewDidLoad() {
        super.viewDidLoad()

        // caloire count from database
        let progress = ProgressData()
        progress.loadData()
        let calories = progress.calories

        // bar for each
        var entries: [BarChartDataEntry] = []
        for i in 0..<calories.count {
            let bar = BarChartDataEntry(x: Double(i), y: calories[i] as! Double)
            entries.append(bar)
        }

        // give the data to chart
        let dataSet = BarChartDataSet(entries: entries, label: "Calories")
        chartView.data = BarChartData(dataSet: dataSet)
        chartView.leftAxis.axisMinimum = 0
        chartView.rightAxis.enabled = false
        chartView.xAxis.labelPosition = .bottom
        chartView.xAxis.granularity = 1
        var labels: [String] = []
        for d in progress.dates {
            labels.append(d as! String)
        }
        chartView.xAxis.valueFormatter = IndexAxisValueFormatter(values: labels)
        
        // goal line from the Goals page
        let goalData = GoalData()
        goalData.loadData()
        let goal = Double(goalData.dailyCalories)

        // find the tallest value so the goal line fits on the chart
        var top = goal
        for c in calories {
            let value = c as! Double
            if value > top {
                top = value
            }
        }
        chartView.leftAxis.axisMaximum = top * 1.2

        if goal > 0 {
            let line = ChartLimitLine(limit: goal, label: "Goal")
            line.lineColor = UIColor.red
            line.lineWidth = 2
            chartView.leftAxis.addLimitLine(line)
        }
    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
