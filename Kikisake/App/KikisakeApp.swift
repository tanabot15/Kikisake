//
//  KikisakeApp.swift
//  Kikisake
//
//  Created by Kenichiro Suzuki on 2026/10/14.
//

import SwiftUI
import SwiftData
import StoreKit
import GoogleMobileAds
import AppTrackingTransparency
import os

@main
struct KikisakeApp: App {
    private let modelContainerManager = ModelContainerManager.shared
    @Bindable private var appState = AppState.shared

    private let proProductId = "com.suzuki.kenichiro.Kikisake.pro"

    private var isOnboardingPresented: Binding<Bool> {
        Binding(
            get: { !appState.hasCompletedOnboarding },
            set: { appState.hasCompletedOnboarding = !$0 }
        )
    }

    init() {
        MobileAds.shared.start(completionHandler: nil)
        PreviewSampleLoader.insertSamplesIfNeeded(into: modelContainerManager.container.mainContext)
    }

    public var body: some Scene {
        WindowGroup {
            MainTabView()
                .modelContainer(modelContainerManager.container)
                .preferredColorScheme(appState.appearanceMode.colorScheme)
                .sheet(isPresented: isOnboardingPresented) {
                    BoardingView(isPresented: isOnboardingPresented)
                        .interactiveDismissDisabled(true)
                }
                .task {
                    await refreshProEntitlement()
                    await requestTrackingPermission()
                }
                .task(priority: .background) {
                    await listenForTransactionUpdates()
                }
        }
    }

    @MainActor
    private func refreshProEntitlement() async {
        var hasActivePro = false
        for await result in Transaction.currentEntitlements {
            if case .verified(let transaction) = result,
               transaction.productID == proProductId,
               transaction.revocationDate == nil {
                hasActivePro = true
                break
            }
        }
        appState.isProVersion = hasActivePro
    }

    private func listenForTransactionUpdates() async {
        for await result in Transaction.updates {
            guard case .verified(let transaction) = result else {
                continue
            }

            if transaction.productID == proProductId {
                await MainActor.run {
                    appState.isProVersion = (transaction.revocationDate == nil)
                }
            }

            await transaction.finish()
        }
    }

    private func requestTrackingPermission() async {
        try? await Task.sleep(for: .seconds(1))
        let status = await ATTrackingManager.requestTrackingAuthorization()
        switch status {
        case .authorized:
            AppLogger.general.info("ATT tracking authorized.")
        case .denied:
            AppLogger.general.info("ATT tracking denied.")
        case .restricted:
            AppLogger.general.info("ATT tracking restricted.")
        case .notDetermined:
            AppLogger.general.info("ATT tracking not determined.")
        @unknown default:
            break
        }
    }
}

#Preview {
    MainTabView()
        .modelContainer(for: [BeverageItem.self, TastingLog.self], inMemory: true)
}

// MARK: - App State & Preferences

public enum ShareCardTheme: String, CaseIterable, Codable, Identifiable {
    case standard
    case noir
    case vivid

    public var id: String { rawValue }

    public var isProOnly: Bool {
        switch self {
        case .standard: false
        case .noir, .vivid: true
        }
    }

    public var displayName: String {
        switch self {
        case .standard: "Standard"
        case .noir: "Noir"
        case .vivid: "Vivid"
        }
    }

    public var subtitle: String {
        switch self {
        case .standard:
            String(localized: "クリーンな白基調の定番レイアウト")
        case .noir:
            String(localized: "黒基調×ゴールドのシックな夜スタイル")
        case .vivid:
            String(localized: "SNS映えする鮮やかでカラフルなアート調")
        }
    }
}

public enum AppearanceMode: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    public var id: String { rawValue }

    public var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }

    public var localizedName: String {
        switch self {
        case .system:
            String(localized: "端末の設定に合わせる")
        case .light:
            String(localized: "ライトモード")
        case .dark:
            String(localized: "ダークモード")
        }
    }
}

public enum LogFilterType {
    case costEffective
    case willingToRepeat
    case agingPotential
}

@Observable
public final class AppState {
    public static let shared = AppState()

    private enum StorageKey {
        static let isProVersion = "saved_is_pro_version"
        static let hasCompletedOnboarding = "saved_has_completed_onboarding"
        static let appearanceMode = "saved_appearance_mode"
        static let shareCardTheme = "saved_share_card_theme"
    }

    public var selectedTab: Int = 0

    public var isProVersion: Bool {
        didSet {
            UserDefaults.standard.set(isProVersion, forKey: StorageKey.isProVersion)
        }
    }

    public var shareCardTheme: ShareCardTheme {
        didSet {
            UserDefaults.standard.set(shareCardTheme.rawValue, forKey: StorageKey.shareCardTheme)
        }
    }

    /// 非Pro版の場合は強制的に .standard にフォールバックするテーマ
    public var effectiveShareCardTheme: ShareCardTheme {
        if isProVersion {
            return shareCardTheme
        }
        return shareCardTheme.isProOnly ? .standard : shareCardTheme
    }

    public var pendingLogFilter: LogFilterType? = nil
    public var pendingAromaTagFilter: String? = nil

    public var hasCompletedOnboarding: Bool {
        didSet {
            UserDefaults.standard.set(hasCompletedOnboarding, forKey: StorageKey.hasCompletedOnboarding)
        }
    }

    public var addFlowViewModel: AddFlowViewModel = AddFlowViewModel()

    public var openingItem: BeverageItem? {
        didSet {
            guard let targetItem = openingItem else { return }
            addFlowViewModel.handleOpeningItem(targetItem)
            selectedTab = 2
            openingItem = nil
        }
    }

    public var appearanceMode: AppearanceMode {
        didSet {
            UserDefaults.standard.set(appearanceMode.rawValue, forKey: StorageKey.appearanceMode)
        }
    }

    private init() {
        let defaults = UserDefaults.standard
        self.hasCompletedOnboarding = defaults.bool(forKey: StorageKey.hasCompletedOnboarding)
        self.isProVersion = defaults.bool(forKey: StorageKey.isProVersion)

        self.shareCardTheme = Self.loadEnum(
            from: defaults,
            key: StorageKey.shareCardTheme,
            defaultValue: .standard
        )
        self.appearanceMode = Self.loadEnum(
            from: defaults,
            key: StorageKey.appearanceMode,
            defaultValue: .system
        )
    }

    private static func loadEnum<T: RawRepresentable>(
        from defaults: UserDefaults,
        key: String,
        defaultValue: T
    ) -> T where T.RawValue == String {
        guard let rawValue = defaults.string(forKey: key),
              let value = T(rawValue: rawValue) else {
            return defaultValue
        }
        return value
    }
}
