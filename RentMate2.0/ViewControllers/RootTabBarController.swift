//
//  RootTabBarController.swift
//  RentMate2.0
//
//  Created by Student1 on 02/09/2025.
//


import UIKit

final class RootTabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()

        let dashboard = UINavigationController(rootViewController: DashboardViewController())
        dashboard.tabBarItem = UITabBarItem(title: "Home", image: UIImage(systemName: "house.fill"), tag: 0)

        let payments = UINavigationController(rootViewController: PaymentsViewController(style: .insetGrouped))
        payments.tabBarItem = UITabBarItem(title: "Payments", image: UIImage(systemName: "creditcard"), tag: 1)

        let tenants = UINavigationController(rootViewController: TenantsViewController(style: .plain))
        tenants.tabBarItem = UITabBarItem(title: "Tenants", image: UIImage(systemName: "person.2"), tag: 2)

        let properties = UINavigationController(rootViewController: PropertiesViewController(style: .plain))
        properties.tabBarItem = UITabBarItem(title: "Properties", image: UIImage(systemName: "building.2"), tag: 3)

        let settings = UINavigationController(rootViewController: SettingsViewController(style: .insetGrouped))
        settings.tabBarItem = UITabBarItem(title: "Settings", image: UIImage(systemName: "gearshape"), tag: 4)

        viewControllers = [dashboard, payments, tenants, properties, settings]
    }
}
