//
//  FoodTableViewCell.swift
//  FitLife
//
//  Created by Nathaniel Abraha on 2026-12-02.
//

import UIKit

class FoodViewCell: UITableViewCell {
    // step 11 - define 2 labels and an image view for our custom cell
    @IBOutlet var img : UIImage!
    @IBOutlet var nameLabel : UILabel!
    @IBOutlet var caloriesLabel : UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
