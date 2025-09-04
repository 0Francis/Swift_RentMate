//
//  SplashViewController.swift
//  RentMate2.0
//
//  Created by Student1 on 02/09/2025.
//


import UIKit

final class SplashViewController: UIViewController {
    private let logo = UIImageView(image: UIImage(named: "AppLogo"))

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(named: "RMBackground") ?? .systemBackground

        logo.contentMode = .scaleAspectFit
        logo.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(logo)

        NSLayoutConstraint.activate([
            logo.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logo.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            logo.widthAnchor.constraint(lessThanOrEqualToConstant: 220),
            logo.heightAnchor.constraint(equalToConstant: 80)
        ])

        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) { [weak self] in
            (UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate)?.setRootDashboard()
        }
    }
}
