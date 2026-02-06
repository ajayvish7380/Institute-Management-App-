import UIKit
import FirebaseFirestore

class AdminSelectStudentsViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!

    var batchId: String!
    var batchName: String!

    private var students: [[String: Any]] = []
    private var selectedStudentIds: Set<String> = []

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Select Students"

        tableView.dataSource = self
        tableView.delegate = self
        tableView.allowsMultipleSelection = true

        fetchUnassignedStudents()
    }
    
    
    @IBAction func assignStudentsTapped(_ sender: UIButton) {

        let db = Firestore.firestore()
        let batch = db.batch()

        for studentId in selectedStudentIds {
            let ref = db.collection("users").document(studentId)
            batch.updateData([
                "batchId": batchId!
            ], forDocument: ref)
        }

        batch.commit { error in
            if let error = error {
                print("Assign error:", error)
                return
            }
            self.navigationController?.popViewController(animated: true)
        }
    }

    

    private func fetchUnassignedStudents() {
        Firestore.firestore()
            .collection("users")
            .whereField("isActive", isEqualTo: true)
            .getDocuments { snapshot, error in

                if let error = error {
                    print(error)
                    return
                }

                self.students = snapshot?.documents.compactMap {
                    let data = $0.data()
                    if data["batchId"] == nil {
                        var d = data
                        d["docId"] = $0.documentID
                        return d
                    }
                    return nil
                } ?? []

                DispatchQueue.main.async {
                    self.tableView.reloadData()
                }
            }
    }
}



extension AdminSelectStudentsViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        students.count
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

        return cell
    }

    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {

        let id = students[indexPath.row]["docId"] as! String
        selectedStudentIds.insert(id)
    }

    func tableView(_ tableView: UITableView,
                   didDeselectRowAt indexPath: IndexPath) {

        let id = students[indexPath.row]["docId"] as! String
        selectedStudentIds.remove(id)
    }
}
