//
//  AdminStudentDetailViewController.swift
//  R_Logixx
//
//  Created by Reetesh Bajpai on 03/02/26.
//

import UIKit
import FirebaseFirestore


class AdminStudentDetailViewController: UIViewController {
    var studentId: String?

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var emailLabel: UILabel!
    @IBOutlet weak var courseLabel: UILabel!
    @IBOutlet weak var batchLabel: UILabel!
    @IBOutlet weak var roleLabel: UILabel!

    var studentData: [String: Any]?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Student Details"

        guard let data = studentData else { return }

        nameLabel.text = data["name"] as? String
        emailLabel.text = data["email"] as? String
        courseLabel.text = data["course"] as? String
        batchLabel.text = data["batch"] as? String
        roleLabel.text = data["role"] as? String
    }
    
    @IBAction func editTapped(_ sender: UIBarButtonItem) {
        openEditScreen()
    }

    
    @IBAction func deleteStudentTapped(_ sender: UIButton) {
        showDeleteConfirmation()
    }

    
    func showDeleteConfirmation() {
        let alert = UIAlertController(
            title: "Delete Student?",
            message: "This student will be removed from active records. You can restore later if needed.",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

        alert.addAction(UIAlertAction(title: "Delete", style: .destructive) { _ in
            self.softDeleteStudent()
        })

        present(alert, animated: true)
    }

    
    func softDeleteStudent() {
        guard let studentId = studentId else { return }

        let db = Firestore.firestore()

        db.collection("users")
          .document(studentId)
          .updateData([
              "isActive": false
          ]) { [weak self] error in

              if let error = error {
                  self?.showErrorAlert(message: error.localizedDescription)
                  return
              }

              self?.showDeleteSuccessAlert()
          }
    }

    
    func showDeleteSuccessAlert() {
        let alert = UIAlertController(
            title: "Student Deleted",
            message: "Student has been removed from active records successfully.",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "OK", style: .default) { _ in
            self.navigationController?.popViewController(animated: true)
        })

        present(alert, animated: true)
    }

    func showErrorAlert(message: String) {
        let alert = UIAlertController(
            title: "Action Failed",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }


    
    func openEditScreen() {

        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminEditStudentVC"
        ) as! AdminEditStudentViewController

        vc.studentData = studentData
        vc.studentId = studentId

        //  LISTEN FOR UPDATED DATA
        vc.onStudentUpdated = { [weak self] updatedData in
            self?.studentData?["name"] = updatedData["name"]
            self?.studentData?["course"] = updatedData["course"]
            self?.studentData?["batch"] = updatedData["batch"]

            self?.updateUI()
        }

        navigationController?.pushViewController(vc, animated: true)
    }

    
    func updateUI() {
        nameLabel.text = studentData?["name"] as? String
        courseLabel.text = studentData?["course"] as? String
        batchLabel.text = studentData?["batch"] as? String
    }

    
}
