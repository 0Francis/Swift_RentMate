//
//  DashboardViewController.swift
//  RentMate2.0
//
//  Created by Student1 on 02/09/2025.
//


import UIKit

final class DashboardViewController: BaseViewController, UITableViewDataSource {
    private let cards = UIStackView()
    private let tenantsCard = StatCard(title: "Tenants")
    private let propertiesCard = StatCard(title: "Properties")
    private let collectedCard = StatCard(title: "Rent Collected")
    private let outstandingCard = StatCard(title: "Outstanding")

    private let table = UITableView(frame: .zero, style: .insetGrouped)

    override func viewDidLoad() {
        super.viewDidLoad()

        let container = UIStackView(arrangedSubviews: [cards, table])
        container.axis = .vertical
        container.spacing = 16
        container.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(container)

        NSLayoutConstraint.activate([
            container.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            container.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            container.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -12),
            container.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        cards.axis = .vertical
        cards.spacing = 12

        let row1 = UIStackView(arrangedSubviews: [tenantsCard, propertiesCard])
        row1.axis = .horizontal; row1.spacing = 12; row1.distribution = .fillEqually

        let row2 = UIStackView(arrangedSubviews: [collectedCard, outstandingCard])
        row2.axis = .horizontal; row2.spacing = 12; row2.distribution = .fillEqually

        cards.addArrangedSubview(row1)
        cards.addArrangedSubview(row2)

        table.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        table.dataSource = self
        table.isScrollEnabled = true

        updateStats()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateStats()
        table.reloadData()
    }

    private func updateStats() {
        let dm = DataManager.shared
        tenantsCard.setValue("\(dm.tenants.count)")
        propertiesCard.setValue("\(dm.properties.count)")
        let totalRent = dm.payments.reduce(0) { $0 + $1.amount }
        collectedCard.setValue("KES \(totalRent)")
        outstandingCard.setValue("KES 0")
    }

    // Recent payments (top 5)
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        min(DataManager.shared.payments.count, 5)
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let p = DataManager.shared.payments.sorted { $0.date > $1.date }[indexPath.row]
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        var cfg = cell.defaultContentConfiguration()
        cfg.text = "\(p.tenant.name) – KES \(p.amount)"
        cfg.secondaryText = "Room \(p.tenant.room) • \(p.date.formatted(date: .abbreviated, time: .omitted))"
        cell.contentConfiguration = cfg
        return cell
    }
}

// Card view
final class StatCard: UIView {
    private let title = UILabel()
    private let value = UILabel()

    init(title: String) {
        super.init(frame: .zero)
        backgroundColor = UIColor(named: "RMCard") ?? .secondarySystemBackground
        layer.cornerRadius = 14
        let stack = UIStackView(arrangedSubviews: [self.title, value])
        stack.axis = .vertical
        stack.spacing = 6
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)
        NSLayoutConstraint.activate([
            heightAnchor.constraint(equalToConstant: 100),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 14),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -14),
            stack.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
        self.title.font = .systemFont(ofSize: 14, weight: .medium)
        self.title.text = title
        value.font = .systemFont(ofSize: 24, weight: .bold)
        value.text = "-"
    }
    required init?(coder: NSCoder) { fatalError() }
    func setValue(_ text: String) { value.text = text }
}
