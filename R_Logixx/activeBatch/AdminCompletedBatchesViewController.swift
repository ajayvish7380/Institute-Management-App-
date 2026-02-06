import UIKit
import FirebaseFirestore

class AdminCompletedBatchesViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    
    let db = Firestore.firestore()
    var batches: [Batch] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
    
        tableView.dataSource = self
        tableView.delegate = self
        
        fetchCompletedBatches()
    }
    
    func fetchCompletedBatches() {
        
        print("fetchCompletedBatches called")
        
        db.collection("batches")
            .whereField("isActive", isEqualTo: false)
            .getDocuments { [weak self] snapshot, error in
                
                if let error = error {
                    print(" fetch error:", error.localizedDescription)
                    return
                }
                
                print("completed docs:", snapshot?.documents.count ?? 0)
                
                guard let self = self else { return }
                self.batches.removeAll()
                
                snapshot?.documents.forEach { doc in
                    print(" ", doc.data())
                    let batch = Batch(id: doc.documentID, data: doc.data())
                    self.batches.append(batch)
                }
                
                self.tableView.reloadData()
            }
    }
}


extension AdminCompletedBatchesViewController:
UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        batches.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(
            withIdentifier: "BatchCell",
            for: indexPath
        ) as! BatchTableViewCell

        cell.configure(with: batches[indexPath.row])
        cell.selectionStyle = .none

        return cell
    }
}

