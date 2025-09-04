//
//  BaseViewController.swift
//  RentMate2.0
//
//  Created by Student1 on 02/09/2025.
//


import UIKit

class BaseViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "RMBackground") ?? .systemBackground
        configureNavBar()
    }

    func configureNavBar() {
        // Left: Logo
        let logoView = UIImageView(image: UIImage(named: "AppLogo"))
        logoView.contentMode = .scaleAspectFit
        logoView.translatesAutoresizingMaskIntoConstraints = false
        let container = UIView(frame: CGRect(x: 0, y: 0, width: 120, height: 32))
        container.addSubview(logoView)
        NSLayoutConstraint.activate([
            logoView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            logoView.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            logoView.heightAnchor.constraint(equalToConstant: 28),
            logoView.widthAnchor.constraint(lessThanOrEqualToConstant: 120)
        ])
        navigationItem.titleView = container

        // Right: Settings + Dark toggle
        let settings = UIBarButtonItem(image: UIImage(systemName: "gearshape"),
                                       style: .plain,
                                       target: self,
                                       action: #selector(openSettings))
        let darkToggle = UIBarButtonItem(image: UIImage(systemName: "moon.circle"),
                                         style: .plain,
                                         target: self,
                                         action: #selector(toggleDarkMode))
        navigationItem.rightBarButtonItems = [settings, darkToggle]
    }

    @objc private func openSettings() {
        let vc = SettingsViewController(style: .insetGrouped)
        navigationController?.pushViewController(vc, animated: true)
    }

    @objc private func toggleDarkMode() {
        let current = view.window?.overrideUserInterfaceStyle ?? .unspecified
        let next: UIUserInterfaceStyle = (current == .dark) ? .light : .dark
        ThemeManager.shared.set(next)
    }
}
