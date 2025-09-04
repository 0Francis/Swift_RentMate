import UIKit

final class AddPropertyViewController: UITableViewController {
    var onSave: ((Property) -> Void)?

    private let nameField = UITextField()
    private let locationField = UITextField()
    private let roomsField = UITextField()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Add Property"
        navigationItem.leftBarButtonItem = UIBarButtonItem(barButtonSystemItem: .cancel, target: self, action: #selector(cancel))
        navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .save, target: self, action: #selector(save))

        nameField.placeholder = "Property name"
        locationField.placeholder = "Location"
        roomsField.placeholder = "Number of rooms"
        roomsField.keyboardType = .numberPad

        tableView = UITableView(frame: .zero, style: .insetGrouped)
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 3 }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell()
        let field: UITextField
        switch indexPath.row {
        case 0: field = nameField
        case 1: field = locationField
        default: field = roomsField
        }
        field.frame = cell.contentView.bounds.insetBy(dx: 15, dy: 4)
        field.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        cell.contentView.addSubview(field)
        return cell
    }

    @objc private func cancel() { dismiss(animated: true) }

    @objc private func save() {
        guard let name = nameField.text, !name.isEmpty,
              let loc = locationField.text, !loc.isEmpty,
              let roomsText = roomsField.text, let rooms = Int(roomsText) else {
            let a = UIAlertController(title: "Missing fields", message: "Enter all fields correctly", preferredStyle: .alert)
            a.addAction(UIAlertAction(title: "OK", style: .default))
            present(a, animated: true); return
        }
        let property = Property(name: name, location: loc, rooms: rooms)
        onSave?(property)
        dismiss(animated: true)
    }
}
