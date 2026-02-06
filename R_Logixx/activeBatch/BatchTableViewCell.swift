import UIKit

class BatchTableViewCell: UITableViewCell {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var timingLabel: UILabel!
    @IBOutlet weak var studentsLabel: UILabel!
    @IBOutlet weak var statusLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
    }

    func configure(with batch: Batch) {
        nameLabel.text = batch.name
        timingLabel.text = batch.timing
        studentsLabel.text = "\(batch.studentCount) Students"

        if batch.isActive {
            statusLabel.text = "Active"
            statusLabel.backgroundColor = .systemGreen
            statusLabel.textColor = .white
        } else {
            statusLabel.text = "Completed"
            statusLabel.backgroundColor = .systemGray
            statusLabel.textColor = .white
        }
    }
}
