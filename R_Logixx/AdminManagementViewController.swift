import UIKit

class AdminManagementViewController: UIViewController,UITableViewDataSource,UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    let items: [(title: String, icon: String)] = [
        ("Students", "person.fill"),
        ("Trainers", "person.2.fill"),
        ("Courses", "book.fill"),
        ("Batches", "person.3.fill"),
        ("Students", "person.fill"),
        ("Trainers", "person.2.fill"),
        ("Courses", "book.fill"),
        ("Batches", "person.3.fill")
    ]

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.dataSource = self
        tableView.delegate = self
    }

    // MARK: - UITableViewDataSource

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return items.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "AdminManagementCell",
            for: indexPath
        ) as! AdminManagementCell

        let item = items[indexPath.row]
        cell.configure(title: item.title, icon: item.icon)

        return cell
    }

    // MARK: - UITableViewDelegate

  	
    
    
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {

        tableView.deselectRow(at: indexPath, animated: true)

        switch indexPath.row {

        case 0:
            openVC(storyboardID: "AdminStudentsVC")

        case 1:
            openVC(storyboardID: "AdminTrainersVC")

        case 2:
            openVC(storyboardID: "AdminCoursesVC")

        case 3:
            openVC(storyboardID: "AdminBatchesVC")

        default:
            break
        }
    }

    func openVC(storyboardID: String) {
        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: storyboardID)
        navigationController?.pushViewController(vc, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 50.0
        }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 142.0
    }
}

