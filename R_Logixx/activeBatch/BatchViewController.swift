//
//  BatcheViewController.swift
//  studentDashBoard
//
//  Created by Parwej on 02/02/26.
//

import UIKit

class BatchViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!

       //  ViewController MODEL banata hai
    let batches: [Batch] = [
        Batch(title: "iOS Development",
              subtitle: "Swift & UIKit",
              students: "20 Students",
              status: .active),

        Batch(title: "Full Stack Web",
              subtitle: "MERN Stack",
              students: "18 Students",
              status: .active),

        Batch(title: "Android Development",
              subtitle: "Kotlin & Jetpack",
              students: "22 Students",
              status: .active),

        Batch(title: "Python Programming",
              subtitle: "Core Python",
              students: "16 Students",
              status: .active),

        Batch(title: "Data Science",
              subtitle: "Python & ML",
              students: "14 Students",
              status: .active),

        Batch(title: "Java Programming",
              subtitle: "Core Java",
              students: "15 Students",
              status: .completed),

        Batch(title: "Web Design",
              subtitle: "HTML, CSS, JS",
              students: "19 Students",
              status: .completed),

        Batch(title: "React Development",
              subtitle: "React & Redux",
              students: "17 Students",
              status: .completed),

        Batch(title: "Node.js Backend",
              subtitle: "Express & MongoDB",
              students: "13 Students",
              status: .completed),

        Batch(title: "Software Testing",
              subtitle: "Manual & Automation",
              students: "21 Students",
              status: .completed)
    ]


       override func viewDidLoad() {
           super.viewDidLoad()

     

           tableView.backgroundColor = .clear
           tableView.separatorStyle = .none

           
           tableView.register(
               UINib(nibName: "BatchTableViewCell", bundle: nil),
               forCellReuseIdentifier: "BatchTableViewCell"
           )
       }
   }
extension BatchViewController: UITableViewDelegate, UITableViewDataSource {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        batches.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "batchcell",
            for: indexPath
        ) as! BatchTableViewCell

        // MODEL → CELL
        cell.configure(with: batches[indexPath.row])
        cell.selectionStyle = .none
        cell.backgroundColor = .clear

        return cell
        
        
    }

    func tableView(_ tableView: UITableView,
                   heightForRowAt indexPath: IndexPath) -> CGFloat {
        95
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        print("✅ Cell Clicked at row:", indexPath.row)
    }
}
