import UIKit

final class SignUpViewController: UIViewController {

    private let nameField = UITextField()
    private let usernameField = UITextField()
    private let emailField = UITextField()
    private let passwordField = UITextField()
    private let confirmPasswordField = UITextField()
    private let roleSwitch = UISegmentedControl(items: ["Tenant", "Landlord"])
    private let signUpButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Sign Up"
        view.backgroundColor = .systemBackground
        setupForm()
    }

    private func setupForm() {
        [nameField, usernameField, emailField, passwordField, confirmPasswordField].forEach {
            $0.borderStyle = .roundedRect
        }

        nameField.placeholder = "Full Name"
        usernameField.placeholder = "Username"
        emailField.placeholder = "Email"
        emailField.autocapitalizationType = .none
        passwordField.placeholder = "Password"
        passwordField.isSecureTextEntry = true
        confirmPasswordField.placeholder = "Confirm Password"
        confirmPasswordField.isSecureTextEntry = true

        roleSwitch.selectedSegmentIndex = 0

        var config = UIButton.Configuration.filled()
        config.title = "Create Account"
        config.cornerStyle = .medium
        config.baseBackgroundColor = .systemGreen
        config.baseForegroundColor = .white
        signUpButton.configuration = config
        signUpButton.addTarget(self, action: #selector(handleSignUp), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [
            nameField, usernameField, emailField,
            passwordField, confirmPasswordField,
            roleSwitch, signUpButton
        ])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }

    @objc private func handleSignUp() {
        guard let name = nameField.text, !name.isEmpty,
              let username = usernameField.text, !username.isEmpty,
              let email = emailField.text, !email.isEmpty,
              let password = passwordField.text, !password.isEmpty,
              let confirm = confirmPasswordField.text, !confirm.isEmpty else {
            let alert = UIAlertController(title: "Error", message: "Fill in all fields", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }

        guard password == confirm else {
            let alert = UIAlertController(title: "Error", message: "Passwords don’t match", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            present(alert, animated: true)
            return
        }

        AuthService.shared.signUp(email: email, password: password) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success:
                    UserDefaults.standard.set(true, forKey: "isLoggedIn")
                    if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
                        sceneDelegate.setRootDashboard()
                    }
                case .failure(let error):
                    let alert = UIAlertController(title: "Sign Up Failed", message: error.localizedDescription, preferredStyle: .alert)
                    alert.addAction(UIAlertAction(title: "OK", style: .default))
                    self?.present(alert, animated: true)
                }
            }
        }
    }
}
