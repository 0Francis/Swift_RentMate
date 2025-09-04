//
//  ThemeManager.swift
//  RentMate2.0
//
//  Created by Student1 on 02/09/2025.
//


import UIKit

final class ThemeManager {
    static let shared = ThemeManager()

    private let themeKey = "rm_theme_override" // "light", "dark", "system"
    var current: UIUserInterfaceStyle {
        let val = UserDefaults.standard.string(forKey: themeKey) ?? "system"
        switch val {
        case "light": return .light
        case "dark":  return .dark
        default:      return .unspecified
        }
    }

    func set(_ style: UIUserInterfaceStyle) {
        let val: String = (style == .light ? "light" : style == .dark ? "dark" : "system")
        UserDefaults.standard.set(val, forKey: themeKey)
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = scene.windows.first {
            applyAppearance(to: window)
        }
    }

    func applyAppearance(to window: UIWindow) {
        window.overrideUserInterfaceStyle = current

        // NavBar style
        let nav = UINavigationBarAppearance()
        nav.configureWithOpaqueBackground()
        nav.backgroundColor = UIColor(named: "RMBackground") ?? .systemBackground
        nav.titleTextAttributes = [.foregroundColor: UIColor.label]
        nav.largeTitleTextAttributes = [.foregroundColor: UIColor.label]
        UINavigationBar.appearance().standardAppearance = nav
        UINavigationBar.appearance().scrollEdgeAppearance = nav
        UINavigationBar.appearance().tintColor = UIColor(named: "RMPrimary") ?? .systemBlue

        // TabBar style
        let tab = UITabBarAppearance()
        tab.configureWithOpaqueBackground()
        tab.backgroundColor = UIColor(named: "RMBackground") ?? .systemBackground
        UITabBar.appearance().standardAppearance = tab
        if #available(iOS 15.0, *) {
            UITabBar.appearance().scrollEdgeAppearance = tab
        }
    }
}
