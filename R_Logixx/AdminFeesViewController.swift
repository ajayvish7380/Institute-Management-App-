import UIKit

class AdminFeesViewController: UIViewController,
                               UITableViewDataSource,
                               UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    let feesData = [
        ("Ajay Kumar", "iOS • Batch A", "₹80,000", "₹50,000", "₹30,000", "PARTIAL"),
        ("Rahul Sharma", "Web • Batch B", "₹60,000", "₹60,000", "₹0", "PAID"),
        ("Ajay Kumar", "iOS • Batch A", "₹80,000", "₹50,000", "₹30,000", "PARTIAL"),
        ("Rahul Sharma", "Web • Batch B", "₹60,000", "₹60,000", "₹0", "PAID"),
        ("Ajay Kumar", "iOS • Batch A", "₹80,000", "₹50,000", "₹30,000", "PARTIAL"),
        ("Rahul Sharma", "Web • Batch B", "₹60,000", "₹60,000", "₹0", "PAID"),
        ("Ajay Kumar", "iOS • Batch A", "₹80,000", "₹50,000", "₹30,000", "PARTIAL"),
        ("Rahul Sharma", "Web • Batch B", "₹60,000", "₹60,000", "₹0", "PAID")
    ]

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 90
    }

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return feesData.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "AdminFeesCell",
            for: indexPath
        ) as! AdminFeesCell

        let item = feesData[indexPath.row]
        cell.configure(
            name: item.0,
            course: item.1,
            total: item.2,
            paid: item.3,
            due: item.4,
            status: item.5
        )

        return cell
    }
    
    
    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 150
    }
}
