//
//  AdminDashboardViewController.swift
//  R_Logixx
//
//  Created by Reetesh Bajpai on 30/01/26.
//

import UIKit
import FirebaseFirestore


class AdminDashboardViewController: UIViewController {
    let db = Firestore.firestore()

    
    @IBOutlet weak var totalStudentsLabel: UILabel!
    @IBOutlet weak var totalTrainersLabel: UILabel!
    @IBOutlet weak var activeBatchesLabel: UILabel!
    @IBOutlet weak var placedStudentsLabel: UILabel!


    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchDashboardCounts()
    }

    
    
    @IBAction func totalStudentsTapped(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminStudentsVC"
        )
        navigationController?.pushViewController(vc, animated: true)
    }

    
    @IBAction func totalTrainersTapped(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminTrainersVC"
        )
        navigationController?.pushViewController(vc, animated: true)
    }

    @IBAction func activeBatchesTapped(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminBatchesVC"
        )
        navigationController?.pushViewController(vc, animated: true)
    }

    
    @IBAction func placedStudentsTapped(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminPlacementsVC"
        )
        navigationController?.pushViewController(vc, animated: true)
    }

    
    
    
    func fetchDashboardCounts() {
        fetchTotalStudents()
        fetchTotalTrainers()
        fetchActiveBatches()
        fetchPlacedStudents()
    }

   
    
    func fetchTotalStudents() {
        db.collection("users")
          .whereField("role", isEqualTo: "student")
          .whereField("isActive", isEqualTo: true)
          .getDocuments { [weak self] snapshot, error in

              if let count = snapshot?.documents.count {
                  self?.totalStudentsLabel.text = "\(count)"
              }
          }
    }

    
    
    func fetchTotalTrainers() {
        db.collection("users")
          .whereField("role", isEqualTo: "trainer")
          .whereField("isActive", isEqualTo: true)
          .getDocuments { [weak self] snapshot, error in

              if let count = snapshot?.documents.count {
                  self?.totalTrainersLabel.text = "\(count)"
              }
          }
    }

    
    func fetchActiveBatches() {
        db.collection("batches")
          .whereField("isActive", isEqualTo: true)
          .getDocuments { [weak self] snapshot, error in

              if let count = snapshot?.documents.count {
                  self?.activeBatchesLabel.text = "\(count)"
              }
          }
    }

    
    func fetchPlacedStudents() {
        db.collection("users")
          .whereField("role", isEqualTo: "student")
          .whereField("isPlaced", isEqualTo: true)
          .getDocuments { [weak self] snapshot, error in

              if let count = snapshot?.documents.count {
                  self?.placedStudentsLabel.text = "\(count)"
              }
          }
    }

    
    

}
