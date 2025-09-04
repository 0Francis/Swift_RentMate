import UIKit

final class AddTenantViewController: UITableViewController {
    var onSave: ((Tenant) -> Void)?

    private let nameField = UITextField()
    private let roomField = UITextField()
    private var selectedProperty: Property?

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Add Tenant"
        navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .cancel, target: self, action: #selector(cancel))
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .save, target: self, action: #selector(save))

        nameField.placeholder = "Full name"
        roomField.placeholder = "Room number"

        tableView = UITableView(frame: .zero, style: .insetGrouped)
    }

    override func numberOfSections(in tableView: UITableView) -> Int { 2 }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        section == 0 ? 2 : DataManager.shared.properties.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            let cell = UITableViewCell()
            let field = indexPath.row == 0 ? nameField : roomField
            field.frame = cell.contentView.bounds.insetBy(dx: 15, dy: 4)
            field.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            cell.contentView.addSubview(field)
            return cell
        } else {
            let property = DataManager.shared.properties[indexPath.row]
            let cell = UITableViewCell(style: .subtitle, reuseIdentifier: nil)
            cell.textLabel?.text = property.name
            cell.detailTextLabel?.text = property.location
            cell.accessoryType = property.id == selectedProperty?.id ? .checkmark : .none
            return cell
        }
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard indexPath.section == 1 else { return }
        selectedProperty = DataManager.shared.properties[indexPath.row]
        tableView.reloadSections([1], with: .automatic)
    }

    @objc private func cancel() { dismiss(animated: true) }

    @objc private func save() {
        guard let name = nameField.text, !name.isEmpty,
              let room = roomField.text, !room.isEmpty,
              let property = selectedProperty else {
            let a = UIAlertController(title: "Missing fields", message: "Enter all fields and select a property", preferredStyle: .alert)
            a.addAction(UIAlertAction(title: "OK", style: .default))
            present(a, animated: true); return
        }
        let tenant = Tenant(name: name, room: room, property: property)
        onSave?(tenant)
        dismiss(animated: true)
    }
}
