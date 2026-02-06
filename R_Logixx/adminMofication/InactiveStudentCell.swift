import UIKit

class InactiveStudentCell: UITableViewCell {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var emailLabel: UILabel!
    @IBOutlet weak var restoreButton: UIButton!

    // Cell se VC ko batane ke liye
    var onRestoreTapped: (() -> Void)?

    @IBAction func restoreButtonTapped(_ sender: UIButton) {
        onRestoreTapped?()
    }
}
