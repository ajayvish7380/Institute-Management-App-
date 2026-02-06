//
//  AdminEditStudentViewController.swift
//  R_Logixx
//
//  Created by Reetesh Bajpai on 03/02/26.
//

import UIKit

import FirebaseFirestore

class AdminEditStudentViewController: UIViewController {
    var onStudentUpdated: (([String: Any]) -> Void)?


    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var courseTextField: UITextField!
    @IBOutlet weak var batchTextField: UITextField!

    let db = Firestore.firestore()

    var studentData: [String: Any]?
    var studentId: String?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Edit Student"

        nameTextField.text = studentData?["name"] as? String
        courseTextField.text = studentData?["course"] as? String
        batchTextField.text = studentData?["batch"] as? String
    }

    @IBAction func saveTapped(_ sender: UIButton) {

        guard let id = studentId else { return }

          let updatedData: [String: Any] = [
              "name": nameTextField.text ?? "",
              "course": courseTextField.text ?? "",
              "batch": batchTextField.text ?? ""
          ]

          db.collection("users").document(id).updateData(updatedData) { error in
              if let error = error {
                  print("Update error:", error.localizedDescription)
              } else {
                  print("Student updated successfully")

                  self.onStudentUpdated?(updatedData)

                  self.navigationController?.popViewController(animated: true)
              }
          }
      }
        
        
        
        
        
        
}

