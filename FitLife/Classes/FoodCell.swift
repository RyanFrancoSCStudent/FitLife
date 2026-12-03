//
//  FoodTableViewCell.swift
//  FitLife
//
//  Created by Nathaniel Abraha on 2026-12-02.
//

import UIKit

class FoodCell: UITableViewCell {
    // Cell display's
    @IBOutlet var nameLabel : UILabel!
    @IBOutlet var caloriesLabel : UILabel!
    @IBOutlet var foodImageView: UIImageView?
    @IBOutlet var foodSwitch: UISwitch!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
}
