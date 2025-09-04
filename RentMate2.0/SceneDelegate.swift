//
//  SceneDelegate.swift
//  RentMate
//
//  Created by Student on 2025.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }

        let window = UIWindow(windowScene: windowScene)

        let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
        if isLoggedIn {
            setRootDashboard(on: window)
        } else {
            setRootOnboarding(on: window)
        }

        self.window = window
        window.makeKeyAndVisible()
    }
}

// MARK: - Root switching helpers
extension SceneDelegate {
    func setRootOnboarding(on window: UIWindow? = nil) {
        guard let window = window ?? self.window else { return }
        let onboardingVC = OnboardingViewController()
        let nav = UINavigationController(rootViewController: onboardingVC)
        window.rootViewController = nav
        window.makeKeyAndVisible()
    }

    func setRootDashboard(on window: UIWindow? = nil) {
        guard let window = window ?? self.window else { return }

        let tab = UITabBarController()
        tab.viewControllers = [
            UINavigationController(rootViewController: DashboardViewController()),
            UINavigationController(rootViewController: PaymentsViewController()),
            UINavigationController(rootViewController: TenantsViewController()),
            UINavigationController(rootViewController: PropertiesViewController()),
            UINavigationController(rootViewController: SettingsViewController())
        ]

        if let items = tab.tabBar.items, items.count == 5 {
            items[0].title = "Dashboard"
            items[0].image = UIImage(systemName: "house.fill")

            items[1].title = "Payments"
            items[1].image = UIImage(systemName: "creditcard.fill")

            items[2].title = "Tenants"
            items[2].image = UIImage(systemName: "person.3.fill")

            items[3].title = "Properties"
            items[3].image = UIImage(systemName: "building.2.fill")

            items[4].title = "Settings"
            items[4].image = UIImage(systemName: "gearshape.fill")
        }

        window.rootViewController = tab
        window.makeKeyAndVisible()
    }
}
