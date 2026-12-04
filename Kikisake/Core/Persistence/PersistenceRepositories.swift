//
//  PersistenceRepositories.swift
//  Kikisake
//
//  Created by Kenichiro Suzuki on 2026/12/04.
//

import Foundation
import SwiftData
import os

// MARK: - Beverage Repository

/// 醸造酒・在庫データの永続化操作を担当するリポジトリ
@MainActor
public final class BeverageRepository {
    private let modelContext: ModelContext

    public init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    /// すべての在庫・アイテムを取得する
    public func fetchAllItems() -> [BeverageItem] {
        let descriptor = FetchDescriptor<BeverageItem>(sortBy: [SortDescriptor(\.createdAt, order: .reverse)])
        do {
            return try modelContext.fetch(descriptor)
        } catch {
            AppLogger.persistence.error("Failed to fetch beverage items: \(error.localizedDescription, privacy: .public)")
            return []
        }
    }

    /// 新規アイテムを追加する
    public func addItem(_ item: BeverageItem) {
        modelContext.insert(item)
        saveContext()
    }

    /// 指定したアイテムを削除する
    public func deleteItem(_ item: BeverageItem) {
        modelContext.delete(item)
        saveContext()
    }

    /// 変更を永続化する
    public func saveContext() {
        do {
            try modelContext.save()
            AppLogger.persistence.info("Successfully saved BeverageItem changes.")
        } catch {
            AppLogger.persistence.error("Failed to save ModelContext: \(error.localizedDescription, privacy: .public)")
        }
    }
}

// MARK: - Tasting Repository

/// テイスティングログの永続化操作を担当するリポジトリ
@MainActor
public final class TastingRepository {
    private let modelContext: ModelContext

    public init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    /// すべてのテイスティングログを取得する
    public func fetchAllLogs() -> [TastingLog] {
        let descriptor = FetchDescriptor<TastingLog>(sortBy: [SortDescriptor(\.date, order: .reverse)])
        do {
            return try modelContext.fetch(descriptor)
        } catch {
            AppLogger.persistence.error("Failed to fetch tasting logs: \(error.localizedDescription, privacy: .public)")
            return []
        }
    }

    /// 新規テイスティングログを追加する
    public func addLog(_ log: TastingLog) {
        modelContext.insert(log)
        saveContext()
    }

    /// 指定したテイスティングログを削除する
    public func deleteLog(_ log: TastingLog) {
        modelContext.delete(log)
        saveContext()
    }

    /// 変更を永続化する
    public func saveContext() {
        do {
            try modelContext.save()
            AppLogger.persistence.info("Successfully saved TastingLog changes.")
        } catch {
            AppLogger.persistence.error("Failed to save ModelContext for logs: \(error.localizedDescription, privacy: .public)")
        }
    }
}
