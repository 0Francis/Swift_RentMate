//
//  Property.swift
//  RentMate2.0
//
//  Created by Student1 on 02/09/2025.
//


import Foundation

struct Property: Identifiable { let id = UUID(); let name: String; let location: String; let rooms: Int }
struct Tenant: Identifiable { let id = UUID(); let name: String; let room: String; let property: Property }
struct Payment: Identifiable { let id = UUID(); let tenant: Tenant; let amount: Int; let date: Date }

enum MockData {
    static let properties: [Property] = [
        .init(name: "Sunrise Hostel", location: "Nairobi West", rooms: 40),
        .init(name: "Kilimani Suites", location: "Kilimani", rooms: 25),
        .init(name: "Karen Flats", location: "Karen", rooms: 30),
        .init(name: "Westlands Apartments", location: "Westlands", rooms: 20)
    ]
    static let tenants: [Tenant] = [
        .init(name: "Alice Mwangi", room: "B12", property: properties[0]),
        .init(name: "Samuel Wanjiru", room: "A03", property: properties[0]),
        .init(name: "James Otieno", room: "C21", property: properties[1]),
        .init(name: "Lilian Njeri", room: "B04", property: properties[1]),
        .init(name: "Brian Kimani", room: "D15", property: properties[2]),
        .init(name: "Mercy Achieng", room: "A09", property: properties[2]),
        .init(name: "Dennis Kiptoo", room: "C18", property: properties[3]),
        .init(name: "Faith Wairimu", room: "B02", property: properties[3]),
        .init(name: "Peter Kariuki", room: "D05", property: properties[0]),
        .init(name: "Cynthia Chebet", room: "C10", property: properties[1]),
        .init(name: "Anthony Njoroge", room: "A07", property: properties[2]),
        .init(name: "Grace Atieno", room: "B14", property: properties[3])
    ]
    static let payments: [Payment] = [
        .init(tenant: tenants[0], amount: 12000, date: .now),
        .init(tenant: tenants[1], amount: 12000, date: .now.addingTimeInterval(-86400)),
        .init(tenant: tenants[2], amount: 12000, date: .now.addingTimeInterval(-172800))
    ]
}

final class DataManager {
    static let shared = DataManager()
    private(set) var tenants: [Tenant]
    private(set) var properties: [Property]
    private(set) var payments: [Payment]
    private init() { properties = MockData.properties; tenants = MockData.tenants; payments = MockData.payments }
    func addTenant(_ t: Tenant) { tenants.append(t) }
    func addProperty(_ p: Property) { properties.append(p) }
    func addPayment(_ p: Payment) { payments.append(p) }
}
