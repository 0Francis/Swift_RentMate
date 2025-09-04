//
//  PaymentsViewController.swift
//  RentMate2.0
//
//  Created by Student1 on 02/09/2025.
//


import UIKit

final class PaymentsViewController: UITableViewController {
    private var payments: [Payment] { DataManager.shared.payments }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Payments"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(addPayment))
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        tableView.reloadData()
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { payments.count }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let p = payments.sorted { $0.date > $1.date }[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        var cfg = cell.defaultContentConfiguration()
        cfg.text = "\(p.tenant.name) – KES \(p.amount)"
        cfg.secondaryText = "Room \(p.tenant.room) • \(p.date.formatted(date: .abbreviated, time: .omitted))"
        cell.contentConfiguration = cfg
        return cell
    }

    @objc private func addPayment() {
        guard !DataManager.shared.tenants.isEmpty else {
            let a = UIAlertController(title: "No tenants", message: "Add a tenant first.", preferredStyle: .alert)
            a.addAction(UIAlertAction(title: "OK", style: .default)); present(a, animated: true); return
        }
        let nav = UINavigationController(rootViewController: AddPaymentViewController())
        if let addVC = nav.viewControllers.first as? AddPaymentViewController {
            addVC.onSave = { DataManager.shared.addPayment($0); self.tableView.reloadData() }
        }
        present(nav, animated: true)
    }
}
