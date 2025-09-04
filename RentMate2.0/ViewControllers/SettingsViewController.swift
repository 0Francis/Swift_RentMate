//
//  SettingsViewController.swift
//  RentMate2.0
//
//  Created by Student1 on 02/09/2025.
//

import UIKit

// MARK: - Settings VC
final class SettingsViewController: UITableViewController {
    
    // MARK: - Sections & Rows
    private enum Section: Int, CaseIterable { case account, app }
    private enum AccountRow: CaseIterable { case login, signup, signout }
    private enum AppRow: CaseIterable { case theme, support }

    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Settings"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
    }

    // MARK: - TableView Data Source
    override func numberOfSections(in tableView: UITableView) -> Int {
        Section.allCases.count
    }

    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        Section(rawValue: section) == .account ? "Account" : "App"
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        Section(rawValue: section) == .account
        ? AccountRow.allCases.count
        : AppRow.allCases.count
    }

    override func tableView(_ tableView: UITableView,
                            cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        var cfg = cell.defaultContentConfiguration()

        if Section(rawValue: indexPath.section) == .account {
            switch AccountRow.allCases[indexPath.row] {
            case .login:
                cfg.text = "Log In"
                cfg.image = UIImage(systemName: "person.badge.key")
            case .signup:
                cfg.text = "Sign Up"
                cfg.image = UIImage(systemName: "person.crop.circle.badge.plus")
            case .signout:
                cfg.text = "Sign Out"
                cfg.image = UIImage(systemName: "rectangle.portrait.and.arrow.right")
            }
        } else {
            switch AppRow.allCases[indexPath.row] {
            case .theme:
                cfg.text = "Theme (toggle in top-right)"
                cfg.image = UIImage(systemName: "moon.circle")
            case .support:
                cfg.text = "Support"
                cfg.image = UIImage(systemName: "questionmark.circle")
            }
        }

        cell.contentConfiguration = cfg
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    // MARK: - TableView Delegate
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)

        if Section(rawValue: indexPath.section) == .account {
            switch AccountRow.allCases[indexPath.row] {
            case .login:
                navigationController?.pushViewController(LoginViewController(), animated: true)

            case .signup:
                navigationController?.pushViewController(SignUpViewController(), animated: true)

            case .signout:
                presentSignOutAlert()
            }
        } else {
            switch AppRow.allCases[indexPath.row] {
            case .theme:
                let alert = UIAlertController(title: "Theme",
                                              message: "Dark/Light mode toggle coming soon.",
                                              preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                present(alert, animated: true)

            case .support:
                navigationController?.pushViewController(SupportViewController(), animated: true)
            }
        }
    }

    // MARK: - Helpers
    private func presentSignOutAlert() {
        let alert = UIAlertController(title: "Sign Out",
                                      message: "Are you sure you want to sign out?",
                                      preferredStyle: .alert)

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))

        alert.addAction(UIAlertAction(title: "Sign Out", style: .destructive) { _ in
            AuthService.shared.signOut()
            UserDefaults.standard.set(false, forKey: "isLoggedIn")

            if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
                sceneDelegate.setRootOnboarding()
            }
        })

        present(alert, animated: true)
    }
}

// MARK: - Support Screen
final class SupportViewController: UIViewController {
    private let faqLabel = UILabel()
    private let contactButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Support"
        view.backgroundColor = .systemBackground
        setupUI()
    }

    private func setupUI() {
        faqLabel.text = "Frequently Asked Questions (coming soon)..."
        faqLabel.textAlignment = .center
        faqLabel.numberOfLines = 0
        faqLabel.font = .systemFont(ofSize: 16)

        var config = UIButton.Configuration.filled()
        config.title = "Contact Support"
        config.baseBackgroundColor = .systemBlue
        config.baseForegroundColor = .white
        config.cornerStyle = .medium
        contactButton.configuration = config
        contactButton.addTarget(self, action: #selector(contactSupport), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [faqLabel, contactButton])
        stack.axis = .vertical
        stack.spacing = 24
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }

    @objc private func contactSupport() {
        let alert = UIAlertController(title: "Support",
                                      message: "Contact us at support@rentmate.com",
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
