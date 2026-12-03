//
//  CollectionRankModel.swift
//  Kikisake
//

import SwiftUI

/// Collection completion rank tiers.
public enum CollectionRankTier: Int, CaseIterable, Identifiable, Comparable {
    case bronze = 1
    case silver = 2
    case gold = 3
    case platinum = 4

    public var id: Int { rawValue }

    public static func < (lhs: CollectionRankTier, rhs: CollectionRankTier) -> Bool {
        lhs.rawValue < rhs.rawValue
    }

    public var tierName: String {
        switch self {
        case .bronze: String(localized: "ブロンズ")
        case .silver: String(localized: "シルバー")
        case .gold: String(localized: "ゴールド")
        case .platinum: String(localized: "プラチナ")
        }
    }

    public var iconName: String {
        switch self {
        case .bronze: "medal.fill"
        case .silver: "star.circle.fill"
        case .gold: "crown.fill"
        case .platinum: "sparkles"
        }
    }

    public var gradientColors: [Color] {
        switch self {
        case .bronze:
            [Color(red: 0.80, green: 0.50, blue: 0.20), Color(red: 0.55, green: 0.32, blue: 0.12)]
        case .silver:
            [Color(red: 0.78, green: 0.82, blue: 0.88), Color(red: 0.48, green: 0.52, blue: 0.60)]
        case .gold:
            [Color(red: 0.98, green: 0.78, blue: 0.18), Color(red: 0.85, green: 0.52, blue: 0.05)]
        case .platinum:
            [Color(red: 0.45, green: 0.78, blue: 0.98), Color(red: 0.32, green: 0.38, blue: 0.85)]
        }
    }

    public var accentColor: Color {
        switch self {
        case .bronze: Color(red: 0.72, green: 0.43, blue: 0.16)
        case .silver: Color(red: 0.52, green: 0.57, blue: 0.65)
        case .gold: Color(red: 0.88, green: 0.62, blue: 0.08)
        case .platinum: Color(red: 0.30, green: 0.56, blue: 0.92)
        }
    }
}

/// Rank badge definition per beverage category and tier.
public struct CollectionRankBadge: Identifiable, Hashable {
    public var id: String { "\(category.rawValue)_\(tier.rawValue)" }
    public let category: BeverageCategory
    public let tier: CollectionRankTier
    public let requiredCount: Int
    public let title: String
    public let subtitle: String

    public static func badges(for category: BeverageCategory) -> [CollectionRankBadge] {
        switch category {
        case .wine:
            return [
                CollectionRankBadge(
                    category: .wine,
                    tier: .bronze,
                    requiredCount: 10,
                    title: String(localized: "見習いソムリエ"),
                    subtitle: String(localized: "主要品種と王道産地の基礎をマスター")
                ),
                CollectionRankBadge(
                    category: .wine,
                    tier: .silver,
                    requiredCount: 30,
                    title: String(localized: "ワインの探究者"),
                    subtitle: String(localized: "世界の銘醸地と多彩なブドウ品種を制覇")
                ),
                CollectionRankBadge(
                    category: .wine,
                    tier: .gold,
                    requiredCount: 70,
                    title: String(localized: "五つ星ソムリエ"),
                    subtitle: String(localized: "希少産地から土着品種まで極めし称号")
                ),
                CollectionRankBadge(
                    category: .wine,
                    tier: .platinum,
                    requiredCount: 100,
                    title: String(localized: "マスター・オブ・ワイン"),
                    subtitle: String(localized: "ワイン図鑑の領域を極めた至高の称号")
                )
            ]
        case .sake:
            return [
                CollectionRankBadge(
                    category: .sake,
                    tier: .bronze,
                    requiredCount: 10,
                    title: String(localized: "見習い利き酒師"),
                    subtitle: String(localized: "代表酒米と名水地の味わいを体感")
                ),
                CollectionRankBadge(
                    category: .sake,
                    tier: .silver,
                    requiredCount: 30,
                    title: String(localized: "銘酒の巡礼者"),
                    subtitle: String(localized: "全国の酒処と多様な酒米の個性を網羅")
                ),
                CollectionRankBadge(
                    category: .sake,
                    tier: .gold,
                    requiredCount: 70,
                    title: String(localized: "匠の利き酒マスター"),
                    subtitle: String(localized: "日本各地の風土と希少米を極めし称号")
                ),
                CollectionRankBadge(
                    category: .sake,
                    tier: .platinum,
                    requiredCount: 110,
                    title: String(localized: "グランド・サケ・マスター"),
                    subtitle: String(localized: "全国の酒米と銘醸地を極めし称号")
                )
            ]
        case .beer:
            return [
                CollectionRankBadge(
                    category: .beer,
                    tier: .bronze,
                    requiredCount: 5,
                    title: String(localized: "クラフトビア・ビギナー"),
                    subtitle: String(localized: "基本のビアスタイルを味わう第一歩")
                ),
                CollectionRankBadge(
                    category: .beer,
                    tier: .silver,
                    requiredCount: 15,
                    title: String(localized: "ホップの冒険者"),
                    subtitle: String(localized: "伝統スタイルからモダンIPAまで制覇")
                ),
                CollectionRankBadge(
                    category: .beer,
                    tier: .gold,
                    requiredCount: 30,
                    title: String(localized: "五つ星ビアテイスター"),
                    subtitle: String(localized: "世界の醸造文化と希少スタイルを極めし称号")
                ),
                CollectionRankBadge(
                    category: .beer,
                    tier: .platinum,
                    requiredCount: 45,
                    title: String(localized: "クラフトビア・グランドマスター"),
                    subtitle: String(localized: "多彩なスタイルと醸造国を制覇した称号")
                )
            ]
        }
    }

    public static func currentBadge(for category: BeverageCategory, unlockedCount: Int) -> CollectionRankBadge? {
        badges(for: category)
            .filter { unlockedCount >= $0.requiredCount }
            .max(by: { $0.tier < $1.tier })
    }

    public static func nextBadge(for category: BeverageCategory, unlockedCount: Int) -> CollectionRankBadge? {
        badges(for: category)
            .filter { unlockedCount < $0.requiredCount }
            .min(by: { $0.tier < $1.tier })
    }
}

/// 産地グループごとのコンプリート達成度に応じて解除されるアチーブメントバッジ
public struct RegionAchievementBadge: Identifiable, Hashable {
    public var id: String { "\(category.rawValue)_\(groupName)" }
    public let category: BeverageCategory
    public let groupName: String
    public let regions: [String]
    public let unlockedCount: Int
    public let totalCount: Int

    public var completionRate: Double {
        guard totalCount > 0 else { return 0.0 }
        return Double(unlockedCount) / Double(totalCount)
    }

    /// 1件以上解除でブロンズ、50%以上でシルバー、80%以上でゴールド、100%でプラチナ
    public var achievedTier: CollectionRankTier? {
        guard unlockedCount > 0, totalCount > 0 else { return nil }
        if unlockedCount >= totalCount {
            return .platinum
        } else if completionRate >= 0.8 {
            return .gold
        } else if completionRate >= 0.5 {
            return .silver
        } else {
            return .bronze
        }
    }

    public var isUnlocked: Bool {
        achievedTier != nil
    }

    public var badgeTitle: String {
        switch achievedTier {
        case .platinum:
            return String(format: String(localized: "%@ 完全制覇マスター"), groupName)
        case .gold:
            return String(format: String(localized: "%@ 熟練ハンター"), groupName)
        case .silver:
            return String(format: String(localized: "%@ エクスプローラー"), groupName)
        case .bronze:
            return String(format: String(localized: "%@ ファースト・ステップ"), groupName)
        case nil:
            return String(format: String(localized: "%@ バッジ"), groupName)
        }
    }
}

public struct RegionBadgeGroup: Identifiable, Hashable {
    public var id: String { name }
    public let name: String
    public let regions: [String]

    public init(name: String, regions: [String]) {
        self.name = name
        self.regions = regions
    }
}

public enum RegionAchievementEvaluator {
    private static let wineGroups: [RegionBadgeGroup] = [
        .init(name: String(localized: "旧世界"), regions: [
            "フランス", "イタリア", "スペイン", "ポルトガル",
            "ドイツ", "オーストリア", "スイス", "ハンガリー",
            "ギリシャ", "ジョージア"
        ]),
        .init(name: String(localized: "新世界"), regions: [
            "アメリカ", "カナダ", "チリ", "アルゼンチン",
            "オーストラリア", "ニュージーランド", "南アフリカ", "ウルグアイ",
            "日本", "レバノン", "イギリス"
        ]),
        .init(name: String(localized: "フランス"), regions: ["フランス"]),
        .init(name: String(localized: "イタリア"), regions: ["イタリア"]),
        .init(name: String(localized: "イベリア半島"), regions: ["スペイン", "ポルトガル"]),
        .init(name: String(localized: "北米"), regions: ["アメリカ", "カナダ"]),
        .init(name: String(localized: "南米"), regions: ["チリ", "アルゼンチン", "ウルグアイ"]),
        .init(name: String(localized: "オセアニア"), regions: ["オーストラリア", "ニュージーランド"]),
        .init(name: String(localized: "欧州（その他）"), regions: [
            "ドイツ", "オーストリア", "スイス", "ハンガリー", "ギリシャ", "ジョージア", "レバノン", "イギリス"
        ]),
        .init(name: String(localized: "日本"), regions: ["日本"]),
        .init(name: String(localized: "アフリカ"), regions: ["南アフリカ"])
    ]

    private static let sakeGroups: [RegionBadgeGroup] = [
        .init(name: String(localized: "東日本"), regions: [
            "北海道", "青森県", "岩手県", "宮城県", "秋田県", "山形県", "福島県",
            "茨城県", "栃木県", "群馬県", "埼玉県", "千葉県", "東京都", "神奈川県",
            "新潟県", "富山県", "石川県", "福井県", "山梨県", "長野県",
            "岐阜県", "静岡県", "愛知県", "三重県"
        ]),
        .init(name: String(localized: "西日本"), regions: [
            "滋賀県", "京都府", "大阪府", "兵庫県", "奈良県", "和歌山県",
            "鳥取県", "島根県", "岡山県", "広島県", "山口県",
            "徳島県", "香川県", "愛媛県", "高知県",
            "福岡県", "佐賀県", "長崎県", "熊本県", "大分県", "宮崎県", "鹿児島県", "沖縄県"
        ]),
        .init(name: String(localized: "北海道・東北"), regions: ["北海道", "青森県", "岩手県", "宮城県", "秋田県", "山形県", "福島県"]),
        .init(name: String(localized: "関東地方"), regions: ["茨城県", "栃木県", "群馬県", "埼玉県", "千葉県", "東京都", "神奈川県"]),
        .init(name: String(localized: "北陸・甲信越"), regions: ["新潟県", "富山県", "石川県", "福井県", "山梨県", "長野県"]),
        .init(name: String(localized: "東海"), regions: ["岐阜県", "静岡県", "愛知県", "三重県"]),
        .init(name: String(localized: "近畿"), regions: ["滋賀県", "京都府", "大阪府", "兵庫県", "奈良県", "和歌山県"]),
        .init(name: String(localized: "中国・四国"), regions: ["鳥取県", "島根県", "岡山県", "広島県", "山口県", "徳島県", "香川県", "愛媛県", "高知県"]),
        .init(name: String(localized: "九州・沖縄"), regions: ["福岡県", "佐賀県", "長崎県", "熊本県", "大分県", "宮崎県", "鹿児島県", "沖縄県"])
    ]

    private static let beerGroups: [RegionBadgeGroup] = [
        .init(name: String(localized: "ヨーロッパ"), regions: ["ドイツ", "チェコ", "ベルギー", "イギリス", "アイルランド", "デンマーク", "エストニア"]),
        .init(name: String(localized: "北米"), regions: ["アメリカ"]),
        .init(name: String(localized: "日本"), regions: ["日本"])
    ]

    public static func groups(for category: BeverageCategory) -> [RegionBadgeGroup] {
        switch category {
        case .wine: wineGroups
        case .sake: sakeGroups
        case .beer: beerGroups
        }
    }

    public static func badges(
        for category: BeverageCategory,
        groupedCompletions: [CollectionRegionGroup]
    ) -> [RegionAchievementBadge] {
        let itemsByRegion = Dictionary(uniqueKeysWithValues: groupedCompletions.map { ($0.region, $0.items) })
        let definitions = groups(for: category)

        return definitions.compactMap { def in
            let entries = def.regions.flatMap { itemsByRegion[$0] ?? [] }
            guard !entries.isEmpty else { return nil }
            let unlocked = entries.filter(\.isUnlocked).count
            return RegionAchievementBadge(
                category: category,
                groupName: def.name,
                regions: def.regions,
                unlockedCount: unlocked,
                totalCount: entries.count
            )
        }
    }
}

/// 王道ピックアップ要素（ブドウ品種・酒米・ビアスタイル）ごとの達成度に応じて解除されるアチーブメントバッジ
public struct ElementAchievementBadge: Identifiable, Hashable {
    public var id: String { "\(category.rawValue)_\(elementName)" }
    public let category: BeverageCategory
    public let elementName: String
    public let unlockedCount: Int
    public let totalCount: Int

    public var completionRate: Double {
        guard totalCount > 0 else { return 0.0 }
        return Double(unlockedCount) / Double(totalCount)
    }

    /// 1件以上解除でブロンズ、50%以上でシルバー、80%以上でゴールド、100%でプラチナ
    public var achievedTier: CollectionRankTier? {
        guard unlockedCount > 0, totalCount > 0 else { return nil }
        if unlockedCount >= totalCount {
            return .platinum
        } else if completionRate >= 0.8 {
            return .gold
        } else if completionRate >= 0.5 {
            return .silver
        } else {
            return .bronze
        }
    }

    public var isUnlocked: Bool {
        achievedTier != nil
    }

    public var badgeTitle: String {
        switch achievedTier {
        case .platinum:
            return String(format: String(localized: "%@ 完全制覇マスター"), elementName)
        case .gold:
            return String(format: String(localized: "%@ 熟練ハンター"), elementName)
        case .silver:
            return String(format: String(localized: "%@ エクスプローラー"), elementName)
        case .bronze:
            return String(format: String(localized: "%@ ファースト・ステップ"), elementName)
        case nil:
            return String(format: String(localized: "%@ バッジ"), elementName)
        }
    }
}

public enum ElementAchievementEvaluator {
    /// ワイン（3産地以上）：7種
    private static let wineElements: [LocalizedStringResource] = [
        "シャルドネ",
        "カベルネ・ソーヴィニヨン",
        "ピノ・ノワール",
        "ソーヴィニヨン・ブラン",
        "シラー / シラーズ",
        "リースリング",
        "メルロ"
    ]

    /// 日本酒（3産地以上）：10種
    private static let sakeElements: [LocalizedStringResource] = [
        "山田錦",
        "五百万石",
        "美山錦",
        "雄町",
        "若水",
        "玉栄",
        "吟のさと",
        "改良信交",
        "ひとごこち",
        "神力"
    ]

    /// ビール（2産地以上）：9種
    private static let beerElements: [LocalizedStringResource] = [
        "ピルスナー",
        "フルーツビール",
        "ヴァイツェン（ヘーフェヴァイツェン）",
        "サワーエール",
        "イングリッシュ・ペールエール",
        "ポーター",
        "インペリアルスタウト",
        "IPA",
        "ヘイジーIPA（ニューイングランドIPA）"
    ]

    public static func targetElements(for category: BeverageCategory) -> [String] {
        switch category {
        case .wine: wineElements.map { String(localized: $0) }
        case .sake: sakeElements.map { String(localized: $0) }
        case .beer: beerElements.map { String(localized: $0) }
        }
    }

    public static func badges(
        for category: BeverageCategory,
        completions: [CollectionCompletionEntry]
    ) -> [ElementAchievementBadge] {
        let itemsByElement = Dictionary(grouping: completions, by: { $0.definition.targetElement })
        let targets = targetElements(for: category)

        return targets.compactMap { element in
            guard let entries = itemsByElement[element], !entries.isEmpty else { return nil }
            let unlocked = entries.filter(\.isUnlocked).count
            return ElementAchievementBadge(
                category: category,
                elementName: element,
                unlockedCount: unlocked,
                totalCount: entries.count
            )
        }
    }
}
