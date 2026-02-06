import UIKit
import FirebaseFirestore

class AdminAddBatchViewController: UIViewController {

    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var timingTextField: UITextField!
    @IBOutlet weak var studentsTextField: UITextField!

    let db = Firestore.firestore()

    @IBAction func saveTapped(_ sender: UIButton) {
        print("save successfull")
        addBatch()
    }

    func addBatch() {

        guard let name = nameTextField.text, !name.isEmpty else {
            print(" name missing")
            return
        }

        guard let timing = timingTextField.text, !timing.isEmpty else {
            print(" timing missing")
            return
        }

        guard let studentsText = studentsTextField.text,
              let studentCount = Int(studentsText) else {
            print(" student count invalid:", studentsTextField.text ?? "nil")
            return
        }

        print("All fields valid")

        let data: [String: Any] = [
            "name": name,
            "timing": timing,
            "studentCount": studentCount,
            "isActive": true,
            "createdAt": Timestamp()
        ]

        db.collection("batches").addDocument(data: data) { error in
            if let error = error {
                print(" Firestore error:", error.localizedDescription)
                return
            }

            print(" Batch added successfully")
            self.navigationController?.popViewController(animated: true)
        }
    }

}
