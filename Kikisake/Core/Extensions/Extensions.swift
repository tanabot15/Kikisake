//
//  Extensions.swift
//  Kikisake
//
//  Created by Kenichiro Suzuki on 2026/12/04.
//

import Foundation
import SwiftUI
import UIKit

// MARK: - Date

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

// MARK: - View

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

// MARK: - Color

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
