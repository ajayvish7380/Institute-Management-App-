import UIKit

class AdminPlacementsViewController: UIViewController,
                                     UITableViewDataSource,
                                     UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    let placements = [
        ("Ajay Kumar", "iOS • Batch A", "TCS", "₹4.5 LPA"),
        ("Rahul Sharma", "Web • Batch B", "Infosys", "₹3.8 LPA"),
        ("Ajay Kumar", "iOS • Batch A", "TCS", "₹4.5 LPA"),
        ("Rahul Sharma", "Web • Batch B", "Infosys", "₹3.8 LPA"),
        ("Ajay Kumar", "iOS • Batch A", "TCS", "₹4.5 LPA"),
        ("Rahul Sharma", "Web • Batch B", "Infosys", "₹3.8 LPA"),
        ("Ajay Kumar", "iOS • Batch A", "TCS", "₹4.5 LPA"),
        ("Rahul Sharma", "Web • Batch B", "Infosys", "₹3.8 LPA")
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
    }

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return placements.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "AdminPlacementCell",
            for: indexPath
        ) as! AdminPlacementCell

        let item = placements[indexPath.row]
        cell.configure(
            name: item.0,
            course: item.1,
            company: item.2,
            package: item.3
        )

        return cell
    }

    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 150
    }
}
