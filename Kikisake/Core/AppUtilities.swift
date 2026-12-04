//
//  AppUtilities.swift
//  Kikisake
//
//  Created by Kenichiro Suzuki on 2026/12/04.
//

import Foundation
import OSLog
import SwiftUI
import UIKit

// MARK: - Constants

/// アプリ全体で共有される定数定義
public enum AppConstants {
    public static let appName = "Kikisake"

    public enum Storage {
        public static let defaultStorageName = "ワインセラー"
        public static let defaultLocation = String(localized: String.LocalizationValue("ワインセラー"))
        public static let availableLocations = [
            String(localized: String.LocalizationValue("ワインセラー")),
            String(localized: String.LocalizationValue("冷蔵庫")),
            String(localized: String.LocalizationValue("常温"))
        ]
    }
}

// MARK: - Formatters

public enum Formatters {
    public static func currencyString(from price: Int) -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.locale = Locale.current
        formatter.currencyCode = "JPY"

        return formatter.string(from: NSNumber(value: price)) ?? "¥\(price)"
    }
}

// MARK: - Logger

public enum AppLogger {
    private static let subsystem = Bundle.main.bundleIdentifier ?? "com.kikisake.app"

    public static let general = Logger(subsystem: subsystem, category: "General")
    public static let persistence = Logger(subsystem: subsystem, category: "Persistence")
    public static let ui = Logger(subsystem: subsystem, category: "UI")
}

// MARK: - Date Extension

extension Date {
    /// 端末のロケールに合わせたフォーマットの文字列へ変換する
    public func toFormattedString(format: String? = nil) -> String {
        let formatter = DateFormatter()
        formatter.locale = .current

        if let format {
            formatter.dateFormat = format
        } else {
            formatter.dateStyle = .medium
            formatter.timeStyle = .none
        }

        return formatter.string(from: self)
    }
}

// MARK: - View Extension

extension View {
    public func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }

    public func cardStyle(backgroundColor: Color = Color(.systemBackground)) -> some View {
        self
            .padding()
            .background(backgroundColor)
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
    }
}

#Preview {
    Text("Card Style Preview")
        .cardStyle()
        .padding()
        .background(Color(.systemGroupedBackground))
}

// MARK: - Color Extension

extension Color {
    public static let kikisakePrimary = Color.accentColor
    public static let kikisakeBackground = Color(.systemGroupedBackground)
    public static let kikisakeCardBackground = Color(.secondarySystemGroupedBackground)

    public init?(hex: String) {
        let trimmed = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        let sanitized = trimmed.hasPrefix("#") ? String(trimmed.dropFirst()) : trimmed

        // 16進数文字列は6桁または8桁（アルファ付き）を想定し、RGB各8bitへビットシフトで抽出する
        var rgb: UInt64 = 0
        guard Scanner(string: sanitized).scanHexInt64(&rgb) else { return nil }

        let red = Double((rgb & 0xFF0000) >> 16) / 255.0
        let green = Double((rgb & 0x00FF00) >> 8) / 255.0
        let blue = Double(rgb & 0x0000FF) / 255.0

        self.init(red: red, green: green, blue: blue)
    }
}
