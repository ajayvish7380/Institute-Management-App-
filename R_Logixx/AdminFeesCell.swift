//
//  AdminFeesCell.swift
//  R_Logixx
//
//  Created by Reetesh Bajpai on 30/01/26.
//

import UIKit

class AdminFeesCell: UITableViewCell {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var courseLabel: UILabel!
    @IBOutlet weak var feesLabel: UILabel!
    @IBOutlet weak var statusLabel: UILabel!

    func configure(name: String,
                   course: String,
                   total: String,
                   paid: String,
                   due: String,
                   status: String) {

        nameLabel.text = name
        courseLabel.text = course
        feesLabel.text = "Total: \(total)   Paid: \(paid)   Due: \(due)"
        statusLabel.text = status
    }
}
