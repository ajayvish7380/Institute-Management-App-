//
//  AdminAddStudentViewController.swift
//  R_Logixx
//
//  Created by Reetesh Bajpai on 03/02/26.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore


class AdminAddStudentViewController: UIViewController {
    let db = Firestore.firestore()

    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var courseTextField: UITextField!
    @IBOutlet weak var batchTextField: UITextField!

    
    override func viewDidLoad() {
        super.viewDidLoad()

      
    }
    
    @IBAction func addStudentButtonTapped(_ sender: UIButton) {
        createStudent()
    }
    
    
    
    
    
    

    func createStudent() {

        guard let name = nameTextField.text, !name.isEmpty,
              let email = emailTextField.text, !email.isEmpty,
              let password = passwordTextField.text, !password.isEmpty else {
            print("Missing required fields")
            return
        }

        Auth.auth().createUser(withEmail: email, password: password) { result, error in

            if let error = error {
                print("Auth error:", error.localizedDescription)
                return
            }

            guard let uid = result?.user.uid else { return }

            let studentData: [String: Any] = [
                "name": name,
                "email": email,
                "role": "student",
                "course": self.courseTextField.text ?? "",
                "batch": self.batchTextField.text ?? "",
                "isActive": true
            ]

            self.db.collection("users").document(uid).setData(studentData) { error in
                if let error = error {
                    print("Firestore error:", error.localizedDescription)
                } else {
                    print("Student added successfully")
                    self.navigationController?.popViewController(animated: true)
                }
            }
        }
    }

   
}
