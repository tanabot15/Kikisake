//
//  KikisakeModels.swift
//  Kikisake
//
//  Created by Kenichiro Suzuki on 2026/12/04.
//

import Foundation
import SwiftData

// MARK: - BeverageCategory

/// 酒種を表す列挙型
public enum BeverageCategory: String, Codable, CaseIterable, Sendable {
    case wine
    case sake
    case beer

    /// Localizable.xcstrings が自動検出し、英訳を行えるように直接文字列リテラルを指定
    public var displayName: String {
        switch self {
        case .wine: String(localized: "ワイン")
        case .sake: String(localized: "日本酒")
        case .beer: String(localized: "ビール")
        }
    }
}

// MARK: - BeverageItem

/// 醸造酒の在庫およびベースアイテム情報を保持するSwiftDataモデル
@Model
public final class BeverageItem {
    @Attribute(.unique) public var id: UUID
    public var name: String                  // 銘柄名
    public var producer: String              // 生産者 / 蔵元 / ブルワリー
    public var categoryRawValue: String      // 酒種（BeverageCategory）
    public var region: String                // 生産地
    public var vintage: String?              // ヴィンテージ / 製造年月
    public var alcoholByVolume: Double?      // アルコール度数 (例: 14.5)
    public var price: Int?                   // 価格

    // 在庫管理
    public var storageLocation: String
    public var purchaseDate: Date?

    // セラー内グリッド位置情報（未配置の場合はnil）
    public var gridRow: Int?
    public var gridColumn: Int?

    // 写真データ（表示用：切り抜き済み or オリジナル）
    @Attribute(.externalStorage) public var imageDatas: [Data]?

    // 切り抜き前のオリジナル写真データ（背景透過の復元・再適用用）
    @Attribute(.externalStorage) public var originalImageDatas: [Data]?

    // 裏面ラベル写真データ
    @Attribute(.externalStorage) public var backImageDatas: [Data]?

    // 背景をくり抜いたかどうか
    public var isBackgroundRemoved: Bool = true

    // 酒種ごとの固有メタデータをJSON形式で保持
    public var specificMetadataJSON: String?

    // リレーションシップ：1つのアイテムに対して複数のテイスティングログ
    @Relationship(deleteRule: .cascade, inverse: \TastingLog.item)
    public var tastingLogs: [TastingLog]?

    public var createdAt: Date

    public var category: BeverageCategory {
        get { BeverageCategory(rawValue: categoryRawValue) ?? .wine }
        set { categoryRawValue = newValue.rawValue }
    }

    public init(
        id: UUID = UUID(),
        name: String,
        producer: String,
        category: BeverageCategory,
        region: String = "",
        vintage: String? = nil,
        alcoholByVolume: Double? = nil,
        price: Int? = nil,
        storageLocation: String = AppConstants.Storage.defaultStorageName,
        purchaseDate: Date? = nil,
        gridRow: Int? = nil,
        gridColumn: Int? = nil,
        imageDatas: [Data]? = nil,
        originalImageDatas: [Data]? = nil,
        backImageDatas: [Data]? = nil,
        isBackgroundRemoved: Bool = true,
        specificMetadataJSON: String? = nil,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.producer = producer
        self.categoryRawValue = category.rawValue
        self.region = region
        self.vintage = vintage
        self.alcoholByVolume = alcoholByVolume
        self.price = price
        self.storageLocation = storageLocation
        self.purchaseDate = purchaseDate
        self.gridRow = gridRow
        self.gridColumn = gridColumn
        self.imageDatas = imageDatas
        self.originalImageDatas = originalImageDatas
        self.backImageDatas = backImageDatas
        self.isBackgroundRemoved = isBackgroundRemoved
        self.specificMetadataJSON = specificMetadataJSON
        self.tastingLogs = []
        self.createdAt = createdAt
    }
}

// MARK: - TastingLog

/// 個別のテイスティング記録を保持するSwiftDataモデル
@Model
public final class TastingLog {
    @Attribute(.unique) public var id: UUID
    public var date: Date                    // 飲んだ日
    public var rating: Double                // 総合スコア (例: 1.0〜5.0)

    // --- 構造化テイスティングデータ ---
    public var appearanceNotes: String       // 外観（清澄度、色調、輝き等）
    public var appearanceColorHex: String    // 色のHEXコード（例: "#991A33"）
    public var aromaTags: [String]           // 香りタグの配列

    // --- 味わい構造パラメータ（基本五味 + タンニン + ボディ + 余韻） ---
    public var sweetness: Double             // 甘味 (0.0〜5.0)
    public var saltiness: Double             // 塩味 (0.0〜5.0)
    public var acidity: Double               // 酸味 (0.0〜5.0)
    public var bitterness: Double            // 苦味 (0.0〜5.0)
    public var umami: Double                 // 旨味 (0.0〜5.0)

    public var tannin: Double?               // タンニン / 渋味（赤・ロゼ・オレンジワイン用）
    public var body: Double                  // ボディ / 重み (0.0〜5.0)
    public var balanceTags: [String]         // バランス評価表現（複数選択）
    public var finishLength: Double          // 余韻の長さ (0.0〜5.0)

    // --- フラグ項目 ---
    public var isCostEffective: Bool         // コスパ（コストパフォーマンスが良いか）
    public var isWillingToRepeat: Bool       // リピート意向（また飲みたいか）
    public var hasAgingPotential: Bool       // 熟成ポテンシャル（さらに寝かせるポテンシャルがあるか）

    // 専門パラメータ（オプショナル）
    public var alcoholByVolume: Double?      // アルコール度数
    public var specificDataJSON: String?     // 日本酒度・酸度・IBU等の酒種特有メタデータ（JSON形式）

    // 料理・ペアリングメモ
    public var pairing: String?

    public var memo: String                  // 総合コメント

    // 評価がユーザーによって入力されたかどうか
    public var isEvaluated: Bool

    // --- ブラインドテイスティング用フィールド ---
    public var isBlind: Bool = false              // ブラインド記録かどうか
    public var guessedVariety: String? = nil      // 予想した品種 / 特定名称 / ビアスタイル（検索・一覧表示用サマリー）
    public var guessedRegion: String? = nil       // 予想した生産地
    public var blindAccuracyScore: Int? = nil     // 正解率 (0〜100%)
    public var blindDataJSON: String? = nil       // 予想詳細・割合・振り返りメモ（BlindTastingPayloadのJSON）

    // リレーション
    public var item: BeverageItem?

    public init(
        id: UUID = UUID(),
        date: Date = Date(),
        rating: Double = 4.0,
        appearanceNotes: String = "",
        appearanceColorHex: String = "#802633",
        aromaTags: [String] = [],
        sweetness: Double = 2.5,
        saltiness: Double = 0.0,
        acidity: Double = 2.5,
        bitterness: Double = 2.5,
        umami: Double = 2.5,
        tannin: Double? = nil,
        body: Double = 2.5,
        balanceTags: [String] = [],
        finishLength: Double = 2.5,
        isCostEffective: Bool = false,
        isWillingToRepeat: Bool = false,
        hasAgingPotential: Bool = false,
        alcoholByVolume: Double? = nil,
        specificDataJSON: String? = nil,
        pairing: String? = nil,
        memo: String = "",
        isEvaluated: Bool = false,
        isBlind: Bool = false,
        guessedVariety: String? = nil,
        guessedRegion: String? = nil,
        blindAccuracyScore: Int? = nil,
        blindDataJSON: String? = nil,
        item: BeverageItem? = nil
    ) {
        self.id = id
        self.date = date
        self.rating = rating
        self.appearanceNotes = appearanceNotes
        self.appearanceColorHex = appearanceColorHex
        self.aromaTags = aromaTags
        self.sweetness = sweetness
        self.saltiness = saltiness
        self.acidity = acidity
        self.bitterness = bitterness
        self.umami = umami
        self.tannin = tannin
        self.body = body
        self.balanceTags = balanceTags
        self.finishLength = finishLength
        self.isCostEffective = isCostEffective
        self.isWillingToRepeat = isWillingToRepeat
        self.hasAgingPotential = hasAgingPotential
        self.alcoholByVolume = alcoholByVolume
        self.specificDataJSON = specificDataJSON
        self.pairing = pairing
        self.memo = memo
        self.isEvaluated = isEvaluated
        self.isBlind = isBlind
        self.guessedVariety = guessedVariety
        self.guessedRegion = guessedRegion
        self.blindAccuracyScore = blindAccuracyScore
        self.blindDataJSON = blindDataJSON
        self.item = item
    }
}

// MARK: - StorageLocation

/// 保管大分類の種類
public enum StorageCategoryType: String, CaseIterable, Codable, Identifiable {
    case cellar = "ワインセラー"
    case refrigerator = "冷蔵庫"
    case roomTemp = "常温"
    case other = "その他"

    public var id: String { rawValue }

    /// Localizable.xcstrings でローカライズされた表示名を取得
    public var localizedName: String {
        String(localized: String.LocalizationValue(rawValue))
    }

    public var defaultIconName: String {
        switch self {
        case .cellar: "cabinet.fill"
        case .refrigerator: "refrigerator.fill"
        case .roomTemp: "humidity.fill"
        case .other: "shippingbox.fill"
        }
    }
}

/// ユーザーが自由に追加・管理できる保管場所モデル
@Model
public final class StorageLocation {
    @Attribute(.unique) public var id: UUID
    public var name: String             // 保管場所の名前（例: "自宅セラー", "サブ冷蔵庫"）
    public var typeRawValue: String     // 種類（"ワインセラー", "冷蔵庫", "常温" など）
    public var memo: String             // 補足メモ

    // グリッド（棚番）管理用のプロパティ
    public var isGridEnabled: Bool      // グリッド表示を有効にするか
    public var gridRows: Int            // 段数（行）
    public var gridColumns: Int         // 1段あたりの本数（列）

    public var createdAt: Date

    public var type: StorageCategoryType {
        get { StorageCategoryType(rawValue: typeRawValue) ?? .cellar }
        set { typeRawValue = newValue.rawValue }
    }

    public init(
        id: UUID = UUID(),
        name: String,
        type: StorageCategoryType,
        memo: String = "",
        isGridEnabled: Bool = false,
        gridRows: Int = 4,
        gridColumns: Int = 6,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.name = name
        self.typeRawValue = type.rawValue
        self.memo = memo
        self.isGridEnabled = isGridEnabled
        self.gridRows = gridRows
        self.gridColumns = gridColumns
        self.createdAt = createdAt
    }
}

// MARK: - Specific Metadata

/// ワインのブレンド品種と割合の構造体
public struct BlendComponent: Codable, Identifiable, Hashable {
    public var id: UUID
    public var variety: String
    public var percentage: Int?

    public init(id: UUID = UUID(), variety: String, percentage: Int? = nil) {
        self.id = id
        self.variety = variety
        self.percentage = percentage
    }
}

/// ワイン固有のメタデータ
public struct WineSpecificMetadata: Codable, Hashable {
    public var wineType: String
    public var grapeVarieties: String
    public var blendComponents: [BlendComponent]
    public var appellation: String?

    public init(
        wineType: String,
        grapeVarieties: String,
        blendComponents: [BlendComponent] = [],
        appellation: String? = nil
    ) {
        self.wineType = wineType
        self.grapeVarieties = grapeVarieties
        self.blendComponents = blendComponents
        self.appellation = appellation
    }
}

/// 日本酒固有のメタデータ
public struct SakeSpecificMetadata: Codable, Hashable {
    public var specificName: String
    public var riceVariety: String
    public var polishingRate: String
    public var sakeMeterValue: String

    public init(
        specificName: String,
        riceVariety: String,
        polishingRate: String,
        sakeMeterValue: String
    ) {
        self.specificName = specificName
        self.riceVariety = riceVariety
        self.polishingRate = polishingRate
        self.sakeMeterValue = sakeMeterValue
    }
}

/// ビール固有のメタデータ
public struct BeerSpecificMetadata: Codable, Hashable {
    public var beerStyle: String
    public var ibu: String

    public init(beerStyle: String, ibu: String) {
        self.beerStyle = beerStyle
        self.ibu = ibu
    }
}

// MARK: - Blind Tasting

/// テイスティング記録の進行モード
public enum TastingEntryMode: String, Codable, CaseIterable, Identifiable {
    case normal
    case blind

    public var id: String { rawValue }

    public var title: String {
        switch self {
        case .normal: return String(localized: "通常記録")
        case .blind: return String(localized: "ブラインド記録")
        }
    }

    public var subtitle: String {
        switch self {
        case .normal: return String(localized: "銘柄を見ながら外観・香り・味わいを記録")
        case .blind: return String(localized: "銘柄を伏せて感覚だけで予想し、あとから答え合わせ")
        }
    }
}

/// ブラインドテイスティングの予想・答え合わせ結果データ（JSON保存用）
public struct BlindTastingPayload: Codable, Hashable {
    // ワイン予想
    public var guessedWineBlend: [BlendComponent]
    public var guessedWineRegion: String

    // 日本酒予想
    public var guessedSakeSpecificName: String
    public var guessedSakeRiceVariety: String
    public var guessedSakeRegion: String

    // ビール予想
    public var guessedBeerStyle: String
    public var guessedBeerRegion: String

    // 振り返り・採点
    public var accuracyScore: Int          // 0〜100 (%)
    public var reflectionMemo: String

    public init(
        guessedWineBlend: [BlendComponent] = [],
        guessedWineRegion: String = "",
        guessedSakeSpecificName: String = "",
        guessedSakeRiceVariety: String = "",
        guessedSakeRegion: String = "",
        guessedBeerStyle: String = "",
        guessedBeerRegion: String = "",
        accuracyScore: Int = 0,
        reflectionMemo: String = ""
    ) {
        self.guessedWineBlend = guessedWineBlend
        self.guessedWineRegion = guessedWineRegion
        self.guessedSakeSpecificName = guessedSakeSpecificName
        self.guessedSakeRiceVariety = guessedSakeRiceVariety
        self.guessedSakeRegion = guessedSakeRegion
        self.guessedBeerStyle = guessedBeerStyle
        self.guessedBeerRegion = guessedBeerRegion
        self.accuracyScore = accuracyScore
        self.reflectionMemo = reflectionMemo
    }
}

/// ブラインド答え合わせの項目別比較結果
public struct BlindComparisonItem: Identifiable, Hashable {
    public let id = UUID()
    public let label: String
    public let guessedText: String
    public let actualText: String
    public let earnedPoints: Int
    public let maxPoints: Int

    public var isFullMatch: Bool { earnedPoints == maxPoints && maxPoints > 0 }
    public var isPartialMatch: Bool { earnedPoints > 0 && earnedPoints < maxPoints }
}

/// 予想と実際のスペックを比較して正解率を算出する評価ロジック
public enum BlindTastingEvaluator {
    public static func evaluate(
        category: BeverageCategory,
        payload: BlindTastingPayload,
        actualRegion: String,
        actualWineBlend: [BlendComponent],
        actualSakeSpecificName: String,
        actualSakeRiceVariety: String,
        actualBeerStyle: String
    ) -> (score: Int, items: [BlindComparisonItem]) {
        switch category {
        case .wine:
            return evaluateWine(
                payload: payload,
                actualRegion: actualRegion,
                actualBlend: actualWineBlend
            )
        case .sake:
            return evaluateSake(
                payload: payload,
                actualRegion: actualRegion,
                actualSpecificName: actualSakeSpecificName,
                actualRiceVariety: actualSakeRiceVariety
            )
        case .beer:
            return evaluateBeer(
                payload: payload,
                actualRegion: actualRegion,
                actualBeerStyle: actualBeerStyle
            )
        }
    }

    // MARK: - Wine (品種 45pt + 割合 25pt + 地域 30pt = 100pt)
    private static func evaluateWine(
        payload: BlindTastingPayload,
        actualRegion: String,
        actualBlend: [BlendComponent]
    ) -> (Int, [BlindComparisonItem]) {
        let validGuessed = payload.guessedWineBlend.filter { !$0.variety.isEmpty }
        let validActual = actualBlend.filter { !$0.variety.isEmpty }

        let varietyPoints = calculateWineVarietyPoints(guessed: validGuessed, actual: validActual)
        let ratioPoints = calculateWineRatioPoints(guessed: validGuessed, actual: validActual)
        // 地域評価 (30pt: 親地域一致で15pt、完全一致で30pt)
        let regionPoints = scoreRegion(guessed: payload.guessedWineRegion, actual: actualRegion, maxPoints: 30)

        let items = [
            BlindComparisonItem(
                label: String(localized: "ブドウ品種"),
                guessedText: joinedVarietiesText(from: validGuessed, emptyFallback: "未選択"),
                actualText: joinedVarietiesText(from: validActual, emptyFallback: "未登録"),
                earnedPoints: varietyPoints,
                maxPoints: 45
            ),
            BlindComparisonItem(
                label: String(localized: "ブレンド割合"),
                guessedText: joinedRatiosText(from: validGuessed, emptyFallback: "未選択", missingPercentageText: "0%"),
                actualText: joinedRatiosText(from: validActual, emptyFallback: "未登録", missingPercentageText: "(割合未登録)"),
                earnedPoints: ratioPoints,
                maxPoints: 25
            ),
            BlindComparisonItem(
                label: String(localized: "生産地"),
                guessedText: payload.guessedWineRegion.isEmpty ? "未選択" : payload.guessedWineRegion,
                actualText: actualRegion.isEmpty ? "未登録" : actualRegion,
                earnedPoints: regionPoints,
                maxPoints: 30
            )
        ]

        return (varietyPoints + ratioPoints + regionPoints, items)
    }

    private static func calculateWineVarietyPoints(
        guessed: [BlendComponent],
        actual: [BlendComponent]
    ) -> Int {
        let guessedSet = Set(guessed.map { normalize($0.variety) })
        let actualSet = Set(actual.map { normalize($0.variety) })
        guard !guessedSet.isEmpty, !actualSet.isEmpty else { return 0 }

        if guessedSet == actualSet {
            return 45
        }
        let intersection = guessedSet.intersection(actualSet)
        guard !intersection.isEmpty else { return 0 }

        let ratio = Double(intersection.count) / Double(max(guessedSet.count, actualSet.count))
        return max(15, Int((45.0 * ratio).rounded()))
    }

    private static func calculateWineRatioPoints(
        guessed: [BlendComponent],
        actual: [BlendComponent]
    ) -> Int {
        var totalPoints = 0
        for g in guessed {
            guard let a = actual.first(where: { normalize($0.variety) == normalize(g.variety) }),
                  let gPct = g.percentage,
                  let aPct = a.percentage else {
                continue
            }
            let diff = abs(gPct - aPct)
            let componentShare = 25.0 / Double(max(actual.count, 1))
            if diff == 0 {
                totalPoints += Int(componentShare.rounded())
            } else if diff <= 10 {
                totalPoints += Int((componentShare * 0.8).rounded())
            } else if diff <= 20 {
                totalPoints += Int((componentShare * 0.5).rounded())
            }
        }
        return min(25, totalPoints)
    }

    private static func joinedVarietiesText(
        from components: [BlendComponent],
        emptyFallback: String
    ) -> String {
        components.isEmpty ? emptyFallback : components.map(\.variety).joined(separator: " / ")
    }

    private static func joinedRatiosText(
        from components: [BlendComponent],
        emptyFallback: String,
        missingPercentageText: String
    ) -> String {
        guard !components.isEmpty else { return emptyFallback }
        return components.map { component in
            let pctText = component.percentage.map { "\($0)%" } ?? missingPercentageText
            return "\(component.variety) \(pctText)"
        }.joined(separator: " · ")
    }

    // MARK: - Sake (特定名称 35pt + 使用米 35pt + 地域 30pt = 100pt)
    private static func evaluateSake(
        payload: BlindTastingPayload,
        actualRegion: String,
        actualSpecificName: String,
        actualRiceVariety: String
    ) -> (Int, [BlindComparisonItem]) {
        let specPoints = isNormalizedMatch(payload.guessedSakeSpecificName, actualSpecificName) ? 35 : 0
        let ricePoints = isNormalizedMatch(payload.guessedSakeRiceVariety, actualRiceVariety) ? 35 : 0
        let regionPoints = scoreRegion(guessed: payload.guessedSakeRegion, actual: actualRegion, maxPoints: 30)

        let items = [
            BlindComparisonItem(
                label: String(localized: "特定名称"),
                guessedText: payload.guessedSakeSpecificName.isEmpty ? "未選択" : payload.guessedSakeSpecificName,
                actualText: actualSpecificName.isEmpty ? "未登録" : actualSpecificName,
                earnedPoints: specPoints,
                maxPoints: 35
            ),
            BlindComparisonItem(
                label: String(localized: "使用米"),
                guessedText: payload.guessedSakeRiceVariety.isEmpty ? "未選択" : payload.guessedSakeRiceVariety,
                actualText: actualRiceVariety.isEmpty ? "未登録" : actualRiceVariety,
                earnedPoints: ricePoints,
                maxPoints: 35
            ),
            BlindComparisonItem(
                label: String(localized: "生産地"),
                guessedText: payload.guessedSakeRegion.isEmpty ? "未選択" : payload.guessedSakeRegion,
                actualText: actualRegion.isEmpty ? "未登録" : actualRegion,
                earnedPoints: regionPoints,
                maxPoints: 30
            )
        ]

        return (specPoints + ricePoints + regionPoints, items)
    }

    // MARK: - Beer (ビアスタイル 60pt + 生産地 40pt = 100pt)
    private static func evaluateBeer(
        payload: BlindTastingPayload,
        actualRegion: String,
        actualBeerStyle: String
    ) -> (Int, [BlindComparisonItem]) {
        let stylePoints = isNormalizedMatch(payload.guessedBeerStyle, actualBeerStyle) ? 60 : 0
        let regionPoints = scoreRegion(guessed: payload.guessedBeerRegion, actual: actualRegion, maxPoints: 40)

        let items = [
            BlindComparisonItem(
                label: String(localized: "ビアスタイル"),
                guessedText: payload.guessedBeerStyle.isEmpty ? "未選択" : payload.guessedBeerStyle,
                actualText: actualBeerStyle.isEmpty ? "未登録" : actualBeerStyle,
                earnedPoints: stylePoints,
                maxPoints: 60
            ),
            BlindComparisonItem(
                label: String(localized: "生産地"),
                guessedText: payload.guessedBeerRegion.isEmpty ? "未選択" : payload.guessedBeerRegion,
                actualText: actualRegion.isEmpty ? "未登録" : actualRegion,
                earnedPoints: regionPoints,
                maxPoints: 40
            )
        ]

        return (stylePoints + regionPoints, items)
    }

    private static func isNormalizedMatch(_ lhs: String, _ rhs: String) -> Bool {
        !lhs.isEmpty && normalize(lhs) == normalize(rhs)
    }

    private static func scoreRegion(guessed: String, actual: String, maxPoints: Int) -> Int {
        guard !guessed.isEmpty, !actual.isEmpty else { return 0 }
        let gNorm = normalize(guessed)
        let aNorm = normalize(actual)
        if gNorm == aNorm {
            return maxPoints
        }
        // "フランス, ボルドー" のような親地域（国・地方）が一致していれば半分の部分点
        let gParent = normalize(guessed.components(separatedBy: ",").first ?? "")
        let aParent = normalize(actual.components(separatedBy: ",").first ?? "")
        if !gParent.isEmpty && gParent == aParent {
            return maxPoints / 2
        }
        return 0
    }

    private static func normalize(_ text: String) -> String {
        text.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }
}
