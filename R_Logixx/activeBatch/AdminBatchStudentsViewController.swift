import UIKit
import FirebaseFirestore

class AdminBatchStudentsViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!

    var batchId: String!
    var batchName: String!

    private var students: [[String: Any]] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        title = batchName

        tableView.dataSource = self
        tableView.delegate = self

        fetchStudents()
    }

    @IBAction func addStudentsTapped(_ sender: UIBarButtonItem) {
        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminSelectStudentsViewController"
        )
        navigationController?.pushViewController(vc, animated: true)
    }
    
    
    
    
    private func fetchStudents() {
        Firestore.firestore()
            .collection("users")
            .whereField("isActive", isEqualTo: true)
            .whereField("batchId", isEqualTo: batchId!)
            .getDocuments { snapshot, error in

                if let error = error {
                    print("Error fetching students:", error)
                    return
                }

                self.students = snapshot?.documents.map {
                    var data = $0.data()
                    data["docId"] = $0.documentID
                    return data
                } ?? []

                DispatchQueue.main.async {
                    self.tableView.reloadData()
                }
            }
    }
}



extension AdminBatchStudentsViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return students.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "StudentCell",
            for: indexPath
        )

        let student = students[indexPath.row]

        cell.textLabel?.text = student["name"] as? String
        cell.detailTextLabel?.text = student["email"] as? String
        cell.accessoryType = .disclosureIndicator

        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {

        let student = students[indexPath.row]

        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminStudentDetailViewController"
        ) as! AdminStudentDetailViewController

        vc.studentId = student["docId"] as? String

        navigationController?.pushViewController(vc, animated: true)
    }
}

