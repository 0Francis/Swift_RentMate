//
//  PropertiesViewController.swift
//  RentMate2.0
//
//  Created by Student1 on 02/09/2025.
//


import UIKit

final class PropertiesViewController: UITableViewController {
    private var properties: [Property] { DataManager.shared.properties }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Properties"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addProperty))
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { properties.count }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let p = properties[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = "\(p.name) – \(p.location) (\(p.rooms) rooms)"
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let property = properties[indexPath.row]
        let filtered = DataManager.shared.tenants.filter { $0.property.id == property.id }
        let vc = TenantsForPropertyVC(tenants: filtered, propertyName: property.name)
        navigationController?.pushViewController(vc, animated: true)
    }

    @objc private func addProperty() {
        let nav = UINavigationController(rootViewController: AddPropertyViewController())
        if let addVC = nav.viewControllers.first as? AddPropertyViewController {
            addVC.onSave = { DataManager.shared.addProperty($0); self.tableView.reloadData() }
        }
        present(nav, animated: true)
    }
}

final class TenantsForPropertyVC: UITableViewController {
    private let tenants: [Tenant]
    init(tenants: [Tenant], propertyName: String) {
        self.tenants = tenants
        super.init(style: .plain)
        title = propertyName
    }
    required init?(coder: NSCoder) { fatalError() }
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
    }
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { tenants.count }
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let t = tenants[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = "\(t.name) • Room \(t.room)"
        return cell
    }
}
