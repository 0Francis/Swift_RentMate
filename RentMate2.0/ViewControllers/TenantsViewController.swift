import UIKit

final class TenantsViewController: UITableViewController {
    private var tenants: [Tenant] { DataManager.shared.tenants }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Tenants"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addTenant))
        
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { tenants.count }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let t = tenants[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        var cfg = cell.defaultContentConfiguration()
        cfg.text = t.name
        cfg.secondaryText = "Room \(t.room) • \(t.property.name)"
        cell.contentConfiguration = cfg
        return cell
    }

    @objc private func addTenant() {
        guard !DataManager.shared.properties.isEmpty else {
            let a = UIAlertController(title: "No properties", message: "Add a property first.", preferredStyle: .alert)
            a.addAction(UIAlertAction(title: "OK", style: .default)); present(a, animated: true); return
        }
        let nav = UINavigationController(rootViewController: AddTenantViewController())
        if let addVC = nav.viewControllers.first as? AddTenantViewController {
            addVC.onSave = { DataManager.shared.addTenant($0); self.tableView.reloadData() }
        }
        present(nav, animated: true)
    }
}
