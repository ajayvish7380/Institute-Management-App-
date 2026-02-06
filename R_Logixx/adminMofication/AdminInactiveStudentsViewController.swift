import UIKit
import FirebaseFirestore

class AdminInactiveStudentsViewController: UIViewController,
                                           UITableViewDataSource,
                                           UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    let db = Firestore.firestore()
    var students: [[String: Any]] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.dataSource = self
        tableView.delegate = self

        fetchInactiveStudents()
    }
    

    func fetchInactiveStudents() {
        db.collection("users")
          .whereField("role", isEqualTo: "student")
          .whereField("isActive", isEqualTo: false)
          .getDocuments { [weak self] snapshot, error in

              guard let self = self else { return }

              self.students.removeAll()

              snapshot?.documents.forEach { doc in
                  var data = doc.data()
                  data["id"] = doc.documentID
                  self.students.append(data)
              }

              self.tableView.reloadData()
          }
    }

    // MARK: - TableView

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return students.count
    }

   
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "InactiveStudentCell",
            for: indexPath
        ) as! InactiveStudentCell

        let student = students[indexPath.row]

        cell.nameLabel.text = student["name"] as? String
        cell.emailLabel.text = student["email"] as? String

        cell.onRestoreTapped = { [weak self] in
            guard let self = self else { return }
            guard let studentId = student["id"] as? String else { return }

            self.showRestoreAlert(studentId: studentId)
        }

        return cell
    }

    
    func showRestoreAlert(studentId: String) {
        let alert = UIAlertController(
            title: "Restore Student?",
            message: "This student will be moved back to active records.",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

        alert.addAction(UIAlertAction(title: "Restore", style: .default) { _ in
            self.restoreStudent(studentId: studentId)
        })

        present(alert, animated: true)
    }

    
    func restoreStudent(studentId: String) {
        db.collection("users")
          .document(studentId)
          .updateData([
              "isActive": true
          ]) { [weak self] error in

              if let error = error {
                  print("Restore failed:", error.localizedDescription)
                  return
              }

              // Refresh inactive list
              self?.fetchInactiveStudents()
          }
    }

    
    
    
}

