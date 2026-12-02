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
