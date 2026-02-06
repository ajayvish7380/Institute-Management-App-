//
//  AdminStudentsViewController.swift
//  R_Logixx
//
//  Created by Reetesh Bajpai on 30/01/26.
//

import UIKit
import FirebaseFirestore

class AdminStudentsViewController: UIViewController,
                                   UITableViewDataSource,
                                   UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    let db = Firestore.firestore()
    var students: [[String: Any]] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Students"

        tableView.dataSource = self
        tableView.delegate = self

        fetchStudents()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchStudents()
    }

    
    
   
    @IBAction func addStuedntTapped(_ sender: UIBarButtonItem) {
        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminAddStudentVC"
        )
        navigationController?.pushViewController(vc, animated: true)
    }
    
    
    @IBAction func inactiveTapped(_ sender: UIBarButtonItem) {
        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminInactiveStudentsVC"
        )
        navigationController?.pushViewController(vc, animated: true)
    }

    
    
    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return students.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: "StudentCell")

        let student = students[indexPath.row]
        cell.textLabel?.text = student["name"] as? String
        cell.detailTextLabel?.text = student["email"] as? String

        cell.accessoryType = .disclosureIndicator
        return cell
    }

    
    func tableView(_ tableView: UITableView,
                   didSelectRowAt indexPath: IndexPath) {

        tableView.deselectRow(at: indexPath, animated: true)

        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminStudentDetailVC"
        ) as! AdminStudentDetailViewController

        let student = students[indexPath.row]

        vc.studentData = student
        vc.studentId = student["id"] as? String

        navigationController?.pushViewController(vc, animated: true)
    }


    
    func fetchStudents() {
        let db = Firestore.firestore()

        db.collection("users")
          .whereField("role", isEqualTo: "student")
          .whereField("isActive", isEqualTo: true)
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



    
    
    
    }
  
