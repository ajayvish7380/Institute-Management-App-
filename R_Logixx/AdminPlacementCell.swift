//
//  AdminPlacementCell.swift
//  R_Logixx
//
//  Created by Reetesh Bajpai on 30/01/26.
//

import UIKit

class AdminPlacementCell: UITableViewCell {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var courseLabel: UILabel!
    @IBOutlet weak var companyLabel: UILabel!

    func configure(name: String,
                   course: String,
                   company: String,
                   package: String) {

        nameLabel.text = name
        courseLabel.text = course
        companyLabel.text = "\(company) • \(package)"
    }
}
