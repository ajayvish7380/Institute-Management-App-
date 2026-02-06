
import UIKit
import FirebaseFirestore

class AdminBatchesViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    
    let db = Firestore.firestore()
    var batches: [Batch] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Batches"
        
        tableView.dataSource = self
        tableView.delegate = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchBatches()
    }
    
    
    @IBAction func addBatchTapped(_ sender: UIBarButtonItem) {
        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
          let vc = storyboard.instantiateViewController(
              withIdentifier: "AdminAddBatchVC"
          ) as! AdminAddBatchViewController
          navigationController?.pushViewController(vc, animated: true)
    }
    
    
    @IBAction func completedTapped(_ sender: UIBarButtonItem) {
        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminCompletedBatchesVC"
        )
        navigationController?.pushViewController(vc, animated: true)
    }

    
    
    
    func fetchBatches() {
        
        print(" fetchBatches called")
        
        db.collection("batches")
            .whereField("isActive", isEqualTo: true)
            .getDocuments { [weak self] snapshot, error in
                
                if let error = error {
                    print(" fetch error:", error.localizedDescription)
                    return
                }
                
                print(" docs count:", snapshot?.documents.count ?? 0)
                
                guard let self = self else { return }
                self.batches.removeAll()
                
                snapshot?.documents.forEach { doc in
                    print(" doc:", doc.data())
                    let batch = Batch(id: doc.documentID, data: doc.data())
                    self.batches.append(batch)
                }
                
                self.tableView.reloadData()
            }
    }
}



extension AdminBatchesViewController: UITableViewDataSource, UITableViewDelegate {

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

        let batch = batches[indexPath.row]
        cell.configure(with: batch)
        cell.selectionStyle = .none

        return cell
    }
    
    
     func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let batch = batches[indexPath.row]

        let storyboard = UIStoryboard(name: "Admin", bundle: nil)
        let vc = storyboard.instantiateViewController(
            withIdentifier: "AdminBatchStudentsViewController"
        ) as! AdminBatchStudentsViewController

        vc.batchId = batch.id
        vc.batchName = batch.name

        navigationController?.pushViewController(vc, animated: true)
    }


    
    func tableView(_ tableView: UITableView,
                   trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath)
    -> UISwipeActionsConfiguration? {

        let completeAction = UIContextualAction(
            style: .destructive,
            title: "Complete"
        ) { [weak self] _, _, completion in

            guard let self = self else { return }
            let batch = self.batches[indexPath.row]
            self.showCompleteConfirmation(batchId: batch.id)
            completion(true)
        }

        completeAction.backgroundColor = .systemOrange
        return UISwipeActionsConfiguration(actions: [completeAction])
    }

    
    func showCompleteConfirmation(batchId: String) {

        let alert = UIAlertController(
            title: "Complete Batch?",
            message: "This batch will be marked as completed.",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

        alert.addAction(UIAlertAction(title: "Complete", style: .destructive) { _ in
            self.completeBatch(batchId: batchId)
        })

        present(alert, animated: true)
    }

    
    
    func completeBatch(batchId: String) {

        db.collection("batches")
          .document(batchId)
          .updateData([
              "isActive": false
          ]) { [weak self] error in

              if let error = error {
                  print(" Complete batch failed:", error.localizedDescription)
                  return
              }

              print(" Batch completed")
              self?.fetchBatches()
          }
    }

    
    
    
    
}
