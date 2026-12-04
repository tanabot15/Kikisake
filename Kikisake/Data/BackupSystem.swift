//
//  BackupSystem.swift
//  Kikisake
//
//  Created by Kenichiro Suzuki on 2026/12/04.
//

import Foundation
import SwiftData
import SwiftUI
import UniformTypeIdentifiers

// MARK: - Payload & DTOs

/// バックアップJSONの最上位ルート構造体
public struct BackupPayload: Codable, Sendable {
    public let schemaVersion: Int
    public let exportedAt: Date
    public let appVersion: String
    public let storageLocations: [StorageLocationDTO]
    public let beverageItems: [BeverageItemDTO]

    public init(
        schemaVersion: Int = 1,
        exportedAt: Date = Date(),
        appVersion: String = "1.0",
        storageLocations: [StorageLocationDTO],
        beverageItems: [BeverageItemDTO]
    ) {
        self.schemaVersion = schemaVersion
        self.exportedAt = exportedAt
        self.appVersion = appVersion
        self.storageLocations = storageLocations
        self.beverageItems = beverageItems
    }
}

public struct StorageLocationDTO: Codable, Sendable {
    public let id: UUID
    public let name: String
    public let typeRawValue: String
    public let memo: String
    public let isGridEnabled: Bool
    public let gridRows: Int
    public let gridColumns: Int
    public let createdAt: Date

    public init(from model: StorageLocation) {
        self.id = model.id
        self.name = model.name
        self.typeRawValue = model.typeRawValue
        self.memo = model.memo
        self.isGridEnabled = model.isGridEnabled
        self.gridRows = model.gridRows
        self.gridColumns = model.gridColumns
        self.createdAt = model.createdAt
    }

    public func toModel() -> StorageLocation {
        let type = StorageCategoryType(rawValue: typeRawValue) ?? .cellar
        return StorageLocation(
            id: id,
            name: name,
            type: type,
            memo: memo,
            isGridEnabled: isGridEnabled,
            gridRows: gridRows,
            gridColumns: gridColumns,
            createdAt: createdAt
        )
    }

    public func apply(to model: StorageLocation) {
        model.name = name
        model.typeRawValue = typeRawValue
        model.memo = memo
        model.isGridEnabled = isGridEnabled
        model.gridRows = gridRows
        model.gridColumns = gridColumns
    }
}

public struct BeverageItemDTO: Codable, Sendable {
    public let id: UUID
    public let name: String
    public let producer: String
    public let categoryRawValue: String
    public let region: String
    public let vintage: String?
    public let alcoholByVolume: Double?
    public let price: Int?
    public let storageLocation: String
    public let purchaseDate: Date?
    public let gridRow: Int?
    public let gridColumn: Int?
    public let imageDatas: [Data]?
    public let specificMetadataJSON: String?
    public let createdAt: Date
    public let tastingLogs: [TastingLogDTO]

    public init(from model: BeverageItem) {
        self.id = model.id
        self.name = model.name
        self.producer = model.producer
        self.categoryRawValue = model.categoryRawValue
        self.region = model.region
        self.vintage = model.vintage
        self.alcoholByVolume = model.alcoholByVolume
        self.price = model.price
        self.storageLocation = model.storageLocation
        self.purchaseDate = model.purchaseDate
        self.gridRow = model.gridRow
        self.gridColumn = model.gridColumn
        self.imageDatas = model.imageDatas
        self.specificMetadataJSON = model.specificMetadataJSON
        self.createdAt = model.createdAt
        self.tastingLogs = (model.tastingLogs ?? []).map { TastingLogDTO(from: $0) }
    }

    public func toModel() -> BeverageItem {
        let category = BeverageCategory(rawValue: categoryRawValue) ?? .wine
        let item = BeverageItem(
            id: id,
            name: name,
            producer: producer,
            category: category,
            region: region,
            vintage: vintage,
            alcoholByVolume: alcoholByVolume,
            price: price,
            storageLocation: storageLocation,
            purchaseDate: purchaseDate,
            gridRow: gridRow,
            gridColumn: gridColumn,
            imageDatas: imageDatas,
            specificMetadataJSON: specificMetadataJSON,
            createdAt: createdAt
        )
        item.tastingLogs = tastingLogs.map { $0.toModel(parentItem: item) }
        return item
    }

    public func apply(to model: BeverageItem) {
        model.name = name
        model.producer = producer
        model.categoryRawValue = categoryRawValue
        model.region = region
        model.vintage = vintage
        model.alcoholByVolume = alcoholByVolume
        model.price = price
        model.storageLocation = storageLocation
        model.purchaseDate = purchaseDate
        model.gridRow = gridRow
        model.gridColumn = gridColumn
        model.imageDatas = imageDatas
        model.specificMetadataJSON = specificMetadataJSON
    }
}

public struct TastingLogDTO: Codable, Sendable {
    public let id: UUID
    public let date: Date
    public let rating: Double
    public let appearanceNotes: String
    public let appearanceColorHex: String
    public let aromaTags: [String]
    public let sweetness: Double
    public let saltiness: Double
    public let acidity: Double
    public let bitterness: Double
    public let umami: Double
    public let tannin: Double?
    public let body: Double
    public let balanceTags: [String]
    public let finishLength: Double
    public let isCostEffective: Bool
    public let isWillingToRepeat: Bool
    public let hasAgingPotential: Bool
    public let alcoholByVolume: Double?
    public let specificDataJSON: String?
    public let memo: String
    public let isEvaluated: Bool

    public init(from model: TastingLog) {
        self.id = model.id
        self.date = model.date
        self.rating = model.rating
        self.appearanceNotes = model.appearanceNotes
        self.appearanceColorHex = model.appearanceColorHex
        self.aromaTags = model.aromaTags
        self.sweetness = model.sweetness
        self.saltiness = model.saltiness
        self.acidity = model.acidity
        self.bitterness = model.bitterness
        self.umami = model.umami
        self.tannin = model.tannin
        self.body = model.body
        self.balanceTags = model.balanceTags
        self.finishLength = model.finishLength
        self.isCostEffective = model.isCostEffective
        self.isWillingToRepeat = model.isWillingToRepeat
        self.hasAgingPotential = model.hasAgingPotential
        self.alcoholByVolume = model.alcoholByVolume
        self.specificDataJSON = model.specificDataJSON
        self.memo = model.memo
        self.isEvaluated = model.isEvaluated
    }

    public func toModel(parentItem: BeverageItem) -> TastingLog {
        TastingLog(
            id: id,
            date: date,
            rating: rating,
            appearanceNotes: appearanceNotes,
            appearanceColorHex: appearanceColorHex,
            aromaTags: aromaTags,
            sweetness: sweetness,
            saltiness: saltiness,
            acidity: acidity,
            bitterness: bitterness,
            umami: umami,
            tannin: tannin,
            body: body,
            balanceTags: balanceTags,
            finishLength: finishLength,
            isCostEffective: isCostEffective,
            isWillingToRepeat: isWillingToRepeat,
            hasAgingPotential: hasAgingPotential,
            alcoholByVolume: alcoholByVolume,
            specificDataJSON: specificDataJSON,
            memo: memo,
            isEvaluated: isEvaluated,
            item: parentItem
        )
    }
}

// MARK: - FileDocument

public struct BackupFileDocument: FileDocument {
    public static var readableContentTypes: [UTType] { [.json] }

    public var payloadData: Data

    public init(payloadData: Data) {
        self.payloadData = payloadData
    }

    public init(configuration: ReadConfiguration) throws {
        guard let data = configuration.file.regularFileContents else {
            throw CocoaError(.fileReadCorruptFile)
        }
        self.payloadData = data
    }

    public func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        FileWrapper(regularFileWithContents: payloadData)
    }
}

// MARK: - BackupManager & Errors

public enum RestoreStrategy: Sendable {
    case replaceAll
    case merge
}

public enum BackupError: LocalizedError {
    case exportFailed(String)
    case importFailed(String)
    case unsupportedSchemaVersion(Int)
    case invalidFile

    public var errorDescription: String? {
        switch self {
        case .exportFailed(let msg):
            String(localized: "エクスポートに失敗しました: \(msg)")
        case .importFailed(let msg):
            String(localized: "リストアに失敗しました: \(msg)")
        case .unsupportedSchemaVersion(let ver):
            String(localized: "サポートされていないデータバージョンです (Version: \(ver))")
        case .invalidFile:
            String(localized: "無効なバックアップファイルです。")
        }
    }
}

@MainActor
public final class BackupManager {
    public static let shared = BackupManager()
    public static let currentSchemaVersion = 1

    private init() {}

    /// 推奨バックアップファイル名を生成（例: Kikisake_Backup_20261027_214500.json）
    public func generateBackupFileName() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyyMMdd_HHmmss"
        let timestamp = formatter.string(from: Date())
        return "Kikisake_Backup_\(timestamp).json"
    }

    /// データのエクスポート（JSON Dataを作成）
    public func exportData(modelContext: ModelContext) throws -> Data {
        do {
            let locations = try modelContext.fetch(FetchDescriptor<StorageLocation>())
            let items = try modelContext.fetch(FetchDescriptor<BeverageItem>())

            let payload = BackupPayload(
                schemaVersion: Self.currentSchemaVersion,
                exportedAt: Date(),
                appVersion: Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0",
                storageLocations: locations.map(StorageLocationDTO.init(from:)),
                beverageItems: items.map(BeverageItemDTO.init(from:))
            )

            let encoder = JSONEncoder()
            encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
            encoder.dateEncodingStrategy = .iso8601

            return try encoder.encode(payload)
        } catch {
            throw BackupError.exportFailed(error.localizedDescription)
        }
    }

    /// データのリストア（JSON Dataからの復元）
    public func importData(from data: Data, strategy: RestoreStrategy, modelContext: ModelContext) throws {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        let payload: BackupPayload
        do {
            payload = try decoder.decode(BackupPayload.self, from: data)
        } catch {
            throw BackupError.importFailed(error.localizedDescription)
        }

        guard payload.schemaVersion <= Self.currentSchemaVersion else {
            throw BackupError.unsupportedSchemaVersion(payload.schemaVersion)
        }

        do {
            switch strategy {
            case .replaceAll:
                try replaceAllData(with: payload, in: modelContext)
            case .merge:
                try mergeData(from: payload, into: modelContext)
            }

            try modelContext.save()
        } catch let error as BackupError {
            throw error
        } catch {
            throw BackupError.importFailed(error.localizedDescription)
        }
    }

    private func replaceAllData(with payload: BackupPayload, in modelContext: ModelContext) throws {
        try modelContext.delete(model: TastingLog.self)
        try modelContext.delete(model: BeverageItem.self)
        try modelContext.delete(model: StorageLocation.self)
        try modelContext.save()

        for locDTO in payload.storageLocations {
            modelContext.insert(locDTO.toModel())
        }

        for itemDTO in payload.beverageItems {
            modelContext.insert(itemDTO.toModel())
        }
    }

    private func mergeData(from payload: BackupPayload, into modelContext: ModelContext) throws {
        let existingLocations = try modelContext.fetch(FetchDescriptor<StorageLocation>())
        let existingLocMap = Dictionary(uniqueKeysWithValues: existingLocations.map { ($0.id, $0) })

        for locDTO in payload.storageLocations {
            if let existing = existingLocMap[locDTO.id] {
                locDTO.apply(to: existing)
            } else {
                modelContext.insert(locDTO.toModel())
            }
        }

        let existingItems = try modelContext.fetch(FetchDescriptor<BeverageItem>())
        let existingItemMap = Dictionary(uniqueKeysWithValues: existingItems.map { ($0.id, $0) })

        for itemDTO in payload.beverageItems {
            if let existing = existingItemMap[itemDTO.id] {
                itemDTO.apply(to: existing)
            } else {
                modelContext.insert(itemDTO.toModel())
            }
        }
    }
}
