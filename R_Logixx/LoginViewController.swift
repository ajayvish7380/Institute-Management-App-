import UIKit
import FirebaseAuth
import FirebaseFirestore



class LoginViewController: UIViewController {

    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var loginButton: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
      
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }


    @IBAction func loginButtonTapped(_ sender: UIButton) {

        guard let email = emailTextField.text, !email.isEmpty,
                  let password = passwordTextField.text, !password.isEmpty else {
                print("Email or password empty")
                return
            }

            Auth.auth().signIn(withEmail: email, password: password) { result, error in

                if let error = error {
                    print("Login failed:", error.localizedDescription)
                    return
                }

                guard let uid = result?.user.uid else {
                    print("UID not found")
                    return
                }

                self.fetchUserRole(uid: uid)
            }

    }

    
    private func fetchUserRole(uid: String) {

        let db = Firestore.firestore()

        db.collection("users").document(uid).getDocument { snapshot, error in

            if let error = error {
                print("Failed to fetch role:", error.localizedDescription)
                return
            }

            guard let data = snapshot?.data(),
                  let roleString = data["role"] as? String else {
                print("Role not found in Firestore")
                return
            }

            let role: UserRole

            switch roleString {
            case "admin":
                role = .admin
            case "trainer":
                role = .trainer
            case "student":
                role = .student
            default:
                print("Invalid role value")
                return
            }

            DispatchQueue.main.async {
                self.openDashboard(for: role)
            }
        }
    }

    
    private func openDashboard(for role: UserRole) {

        let storyboardName: String
        let identifier: String

        switch role {
        case .admin:
            storyboardName = "Admin"
            identifier = "AdminTabBarController"

        case .trainer:
            storyboardName = "Trainer"
            identifier = "TrainerTabBarController"

        case .student:
            storyboardName = "Student"
            identifier = "StudentTabBarController"
        }

        let storyboard = UIStoryboard(name: storyboardName, bundle: nil)
        let vc = storyboard.instantiateViewController(withIdentifier: identifier)

        self.navigationController?.pushViewController(vc, animated: true)
       
    }

  

    private func setupUI() {
        // TextFields styling
        emailTextField.autocapitalizationType = .none
        emailTextField.keyboardType = .emailAddress
        emailTextField.borderStyle = .roundedRect

        passwordTextField.isSecureTextEntry = true
        passwordTextField.borderStyle = .roundedRect

        // Button styling
        loginButton.layer.cornerRadius = 10
    }
    
    
    
    
    
}






//fetchUserRole function
//Firestore se users/{uid} read karta hai
//role field nikalta hai
//String → UserRole enum me convert karta hai
//Us role ke basis pe sahi TabBar open karta hai
