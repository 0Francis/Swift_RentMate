//
//  AddPaymentViewController.swift
//  RentMate2.0
//
//  Created by Student1 on 02/09/2025.
//


import UIKit

final class AddPaymentViewController: UITableViewController {
    var onSave: ((Payment) -> Void)?

    private let amountField = UITextField()
    private var selectedTenant: Tenant?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Add Payment"
        navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .cancel, target: self, action: #selector(cancel))
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .save, target: self, action: #selector(save))

        amountField.placeholder = "Amount (KES)"
        amountField.keyboardType = .numberPad

        tableView = UITableView(frame: .zero, style: .insetGrouped)
    }

    override func numberOfSections(in tableView: UITableView) -> Int { 2 }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        section == 0 ? 1 : DataManager.shared.tenants.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            let cell = UITableViewCell()
            amountField.frame = cell.contentView.bounds.insetBy(dx: 15, dy: 4)
            amountField.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            cell.contentView.addSubview(amountField)
            return cell
        } else {
            let tenant = DataManager.shared.tenants[indexPath.row]
            let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
            cell.textLabel?.text = tenant.name
            cell.detailTextLabel?.text = "Room \(tenant.room) • \(tenant.property.name)"
            cell.accessoryType = tenant.id == selectedTenant?.id ? .checkmark : .none
            return cell
        }
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard indexPath.section == 1 else { return }
        selectedTenant = DataManager.shared.tenants[indexPath.row]
        tableView.reloadSections([1], with: .automatic)
    }

    @objc private func cancel() { dismiss(animated: true) }

    @objc private func save() {
        guard let amtText = amountField.text, let amt = Int(amtText), amt > 0,
              let tenant = selectedTenant else {
            let a = UIAlertController(title: "Missing fields", message: "Enter amount and select tenant", preferredStyle: .alert)
            a.addAction(UIAlertAction(title: "OK", style: .default))
            present(a, animated: true); return
        }
        let payment = Payment(tenant: tenant, amount: amt, date: .now)
        onSave?(payment)
        dismiss(animated: true)
    }
}
