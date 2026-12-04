//
//  SampleDataProvider.swift
//  Kikisake
//
//  Created by Kenichiro Suzuki on 2026/12/04.
//

import SwiftUI
import SwiftData
import UIKit
import os

// MARK: - Shared Helpers

private enum SampleDataCodec {
    private static let encoder = JSONEncoder()

    static func encodeJSON<T: Encodable>(_ value: T) -> String? {
        guard let data = try? encoder.encode(value) else { return nil }
        return String(data: data, encoding: .utf8)
    }
}

// MARK: - Sample Loader

public enum PreviewSampleLoader {
    private struct DefaultLocationSpec {
        let name: String
        let aliases: [String]
        let type: StorageCategoryType
        let memo: String
        let rows: Int
        let cols: Int
    }

    static var isEnglish: Bool {
        let currentLang = Bundle.main.preferredLocalizations.first
            ?? Locale.current.language.languageCode?.identifier
            ?? "ja"
        return currentLang.hasPrefix("en")
    }

    static func localizedStorageName(for type: StorageCategoryType, isEnglish: Bool) -> String {
        switch type {
        case .cellar:
            return isEnglish ? "Wine Cellar" : "ワインセラー"
        case .refrigerator:
            return isEnglish ? "Refrigerator" : "冷蔵庫"
        case .roomTemp:
            return isEnglish ? "Room Temp" : "常温"
        case .other:
            return isEnglish ? "Other" : "その他"
        }
    }

    private static var defaultLocationSpecs: [DefaultLocationSpec] {
        [
            DefaultLocationSpec(
                name: localizedStorageName(for: .cellar, isEnglish: isEnglish),
                aliases: ["ワインセラー", "Wine Cellar"],
                type: .cellar,
                memo: isEnglish ? "Default Cellar" : "デフォルトセラー",
                rows: 4,
                cols: 6
            ),
            DefaultLocationSpec(
                name: localizedStorageName(for: .refrigerator, isEnglish: isEnglish),
                aliases: ["冷蔵庫", "Refrigerator"],
                type: .refrigerator,
                memo: isEnglish ? "For Fresh Sake" : "生酒用",
                rows: 3,
                cols: 4
            ),
            DefaultLocationSpec(
                name: localizedStorageName(for: .roomTemp, isEnglish: isEnglish),
                aliases: ["常温", "Room Temp"],
                type: .roomTemp,
                memo: isEnglish ? "Room Temperature Storage" : "常温保管",
                rows: 2,
                cols: 4
            )
        ]
    }

    private static func shouldInsertDefaultLocation(
        _ spec: DefaultLocationSpec,
        existingNames: Set<String>
    ) -> Bool {
        !existingNames.contains(spec.name) && spec.aliases.allSatisfy { !existingNames.contains($0) }
    }

    public static func insertDefaultLocationsIfNeeded(into context: ModelContext) {
        let locationDescriptor = FetchDescriptor<StorageLocation>()
        let existingLocations = (try? context.fetch(locationDescriptor)) ?? []
        let locationNames = Set(existingLocations.map(\.name))

        var needsSave = false
        for spec in defaultLocationSpecs where shouldInsertDefaultLocation(spec, existingNames: locationNames) {
            let location = StorageLocation(
                name: spec.name,
                type: spec.type,
                memo: spec.memo,
                isGridEnabled: true,
                gridRows: spec.rows,
                gridColumns: spec.cols
            )
            context.insert(location)
            needsSave = true
        }

        if needsSave {
            try? context.save()
            AppLogger.persistence.info("Created default storage locations.")
        }
    }

    static func loadAssetImageData(named name: String) -> Data? {
        guard let uiImage = UIImage(named: name) else {
            AppLogger.persistence.warning("Asset '\(name, privacy: .public)' not found for sample data.")
            return nil
        }
        return uiImage.jpegData(compressionQuality: 0.8)
    }

    @MainActor
    public static func insertSamples(into context: ModelContext) {
        insertDefaultLocationsIfNeeded(into: context)

        let entries = SampleBeverageFactory.makeAll(isEnglish: isEnglish)
        for entry in entries {
            context.insert(entry.item)
            context.insert(entry.log)
        }

        try? context.save()
        AppLogger.persistence.info("Inserted sample data (locale: \(isEnglish ? "en" : "ja", privacy: .public)).")
    }

    public static func insertSamplesIfNeeded(into context: ModelContext) {
        insertDefaultLocationsIfNeeded(into: context)

        #if DEBUG
        let descriptor = FetchDescriptor<BeverageItem>()
        guard let count = try? context.fetchCount(descriptor), count == 0 else {
            return
        }
        insertSamples(into: context)
        #endif
    }
}

// MARK: - Sample Beverage Factory

struct SampleBeverageEntry {
    let item: BeverageItem
    let log: TastingLog
}

enum SampleBeverageFactory {
    static func makeAll(isEnglish: Bool) -> [SampleBeverageEntry] {
        [
            makeMargaux(isEnglish: isEnglish),
            makeMeursault(isEnglish: isEnglish),
            makeAramasa(isEnglish: isEnglish),
            makeJuyondai(isEnglish: isEnglish),
            makeInedit(isEnglish: isEnglish)
        ]
    }

    private static func imageDataList(named assetName: String) -> [Data]? {
        guard let data = PreviewSampleLoader.loadAssetImageData(named: assetName) else {
            return nil
        }
        return [data]
    }

    private static func makeMargaux(isEnglish: Bool) -> SampleBeverageEntry {
        let cellarName = PreviewSampleLoader.localizedStorageName(for: .cellar, isEnglish: isEnglish)
        let metadata = WineSpecificMetadata(
            wineType: isEnglish ? "Red" : "赤",
            grapeVarieties: isEnglish ? "Cabernet Sauvignon, Merlot" : "カベルネ・ソーヴィニヨン, メルロ",
            blendComponents: [
                BlendComponent(variety: "Cabernet Sauvignon", percentage: 87),
                BlendComponent(variety: "Merlot", percentage: 10),
                BlendComponent(variety: "Petit Verdot", percentage: 3)
            ],
            appellation: "Margaux AOC"
        )
        let item = BeverageItem(
            name: "Château Margaux 2015",
            producer: "Château Margaux",
            category: .wine,
            region: isEnglish ? "Bordeaux, France" : "ボルドー, フランス",
            vintage: "2015",
            alcoholByVolume: 13.5,
            price: 85000,
            storageLocation: cellarName,
            gridRow: 1,
            gridColumn: 1,
            imageDatas: imageDataList(named: "sample_wine_1"),
            specificMetadataJSON: SampleDataCodec.encodeJSON(metadata)
        )
        let log = TastingLog(
            date: Date().addingTimeInterval(-86400 * 3),
            rating: 4.9,
            appearanceNotes: isEnglish ? "Raspberry Red" : "ラズベリーレッド",
            appearanceColorHex: "#CC334D",
            aromaTags: isEnglish ? ["Strawberry", "Raspberry", "Blackberry", "Tea"] : ["イチゴ", "ラズベリー", "ブラックベリー", "紅茶"],
            sweetness: 2.0,
            saltiness: 0.0,
            acidity: 4.2,
            bitterness: 2.0,
            umami: 2.5,
            tannin: 4.5,
            body: 4.8,
            balanceTags: isEnglish ? ["Rich", "Full-bodied"] : ["豊潤な", "厚みのある"],
            finishLength: 5.0,
            isCostEffective: false,
            isWillingToRepeat: true,
            hasAgingPotential: true,
            memo: isEnglish ? "Overwhelming elegance and complexity. Rich fruit gracefully integrated." : "圧倒的な気品と複雑味。豊かな果実味が美しく溶け込んでいる。",
            isEvaluated: true,
            item: item
        )
        return SampleBeverageEntry(item: item, log: log)
    }

    private static func makeMeursault(isEnglish: Bool) -> SampleBeverageEntry {
        let cellarName = PreviewSampleLoader.localizedStorageName(for: .cellar, isEnglish: isEnglish)
        let metadata = WineSpecificMetadata(
            wineType: isEnglish ? "White" : "白",
            grapeVarieties: "Chardonnay",
            blendComponents: [
                BlendComponent(variety: "Chardonnay", percentage: 100)
            ],
            appellation: "Meursault AOC"
        )
        let item = BeverageItem(
            name: "Domaine Leflaive Meursault 2020",
            producer: "Domaine Leflaive",
            category: .wine,
            region: isEnglish ? "Burgundy, France" : "ブルゴーニュ, フランス",
            vintage: "2020",
            alcoholByVolume: 13.0,
            price: 24000,
            storageLocation: cellarName,
            gridRow: 1,
            gridColumn: 2,
            imageDatas: imageDataList(named: "sample_wine_2"),
            specificMetadataJSON: SampleDataCodec.encodeJSON(metadata)
        )
        let log = TastingLog(
            date: Date().addingTimeInterval(-86400 * 5),
            rating: 4.7,
            appearanceNotes: isEnglish ? "Champagne" : "シャンパン",
            appearanceColorHex: "#F4EBC7",
            aromaTags: isEnglish ? ["Citrus", "Green Apple", "Apple", "Pear"] : ["柑橘類", "青リンゴ", "リンゴ", "洋梨"],
            sweetness: 2.0,
            saltiness: 0.0,
            acidity: 4.0,
            bitterness: 1.5,
            umami: 3.0,
            tannin: nil,
            body: 4.2,
            balanceTags: isEnglish ? ["Mellow", "Rich"] : ["まろやかな", "豊潤な"],
            finishLength: 4.6,
            isCostEffective: false,
            isWillingToRepeat: true,
            hasAgingPotential: true,
            memo: isEnglish ? "Exquisite balance between texture and crisp minerals. Elegant finish." : "質感と引き締まったミネラルのバランスが絶妙。エレガントな余韻。",
            isEvaluated: true,
            item: item
        )
        return SampleBeverageEntry(item: item, log: log)
    }

    private static func makeAramasa(isEnglish: Bool) -> SampleBeverageEntry {
        let fridgeName = PreviewSampleLoader.localizedStorageName(for: .refrigerator, isEnglish: isEnglish)
        let metadata = SakeSpecificMetadata(
            specificName: isEnglish ? "Tokubetsu Junmai Namagenshu" : "特別純米 生原酒",
            riceVariety: isEnglish ? "Akita Sake Rice" : "秋田県産酒造好適米",
            polishingRate: "65%",
            sakeMeterValue: "+1.0"
        )
        let item = BeverageItem(
            name: "Aramasa No.6 R-type",
            producer: "Aramasa Sake Brewery",
            category: .sake,
            region: isEnglish ? "Akita, Japan" : "秋田県",
            vintage: "2026/04",
            alcoholByVolume: 13.0,
            price: 2400,
            storageLocation: fridgeName,
            gridRow: 1,
            gridColumn: 1,
            imageDatas: imageDataList(named: "sample_sake_1"),
            specificMetadataJSON: SampleDataCodec.encodeJSON(metadata)
        )
        let log = TastingLog(
            date: Date().addingTimeInterval(-86400 * 1),
            rating: 4.7,
            appearanceNotes: isEnglish ? "Colorless & Transparent" : "無色透明",
            appearanceColorHex: "#F2F2F7",
            aromaTags: isEnglish ? ["Yellow Apple", "Pear", "White Peach", "Banana"] : ["黄色いリンゴ", "洋ナシ", "白桃", "バナナ"],
            sweetness: 3.2,
            saltiness: 0.0,
            acidity: 3.8,
            bitterness: 1.5,
            umami: 3.5,
            tannin: nil,
            body: 3.0,
            balanceTags: isEnglish ? ["Juicy", "Mellow"] : ["ジューシーな", "まろやかな"],
            finishLength: 4.2,
            isCostEffective: true,
            isWillingToRepeat: true,
            hasAgingPotential: false,
            memo: isEnglish ? "Wonderful balance of juicy acidity and elegant sweetness. Exceptional crisp finish." : "ジューシーな酸味と上品な甘みのバランスが素晴らしい。キレも抜群。",
            isEvaluated: true,
            item: item
        )
        return SampleBeverageEntry(item: item, log: log)
    }

    private static func makeJuyondai(isEnglish: Bool) -> SampleBeverageEntry {
        let fridgeName = PreviewSampleLoader.localizedStorageName(for: .refrigerator, isEnglish: isEnglish)
        let metadata = SakeSpecificMetadata(
            specificName: isEnglish ? "Junmai Daiginjo" : "純米大吟醸",
            riceVariety: "山田錦",
            polishingRate: "50%",
            sakeMeterValue: "+2.0"
        )
        let item = BeverageItem(
            name: "Juyondai Junmai Daiginjo",
            producer: "Takagi Shuzo",
            category: .sake,
            region: isEnglish ? "Yamagata, Japan" : "山形県",
            vintage: "2026/02",
            alcoholByVolume: 15.0,
            price: 5500,
            storageLocation: fridgeName,
            gridRow: 1,
            gridColumn: 2,
            imageDatas: imageDataList(named: "sample_sake_2"),
            specificMetadataJSON: SampleDataCodec.encodeJSON(metadata)
        )
        let log = TastingLog(
            date: Date().addingTimeInterval(-86400 * 4),
            rating: 4.9,
            appearanceNotes: isEnglish ? "Pale Yellow" : "微黄色",
            appearanceColorHex: "#FAF5D9",
            aromaTags: isEnglish ? ["Melon", "Burdock", "Almond", "Cooked Rice"] : ["メロン", "ゴボウ", "アーモンド", "炊いた米"],
            sweetness: 3.5,
            saltiness: 0.0,
            acidity: 2.8,
            bitterness: 1.0,
            umami: 4.0,
            tannin: nil,
            body: 3.5,
            balanceTags: isEnglish ? ["Smooth", "Rich"] : ["スムーズな", "豊潤な"],
            finishLength: 4.8,
            isCostEffective: true,
            isWillingToRepeat: true,
            hasAgingPotential: false,
            memo: isEnglish ? "Exquisite fruity aroma with a luxurious, smooth texture. Exceptional depth." : "芳醇な果実香と圧倒的なめらかさ。気品に満ちた極上の味わい。",
            isEvaluated: true,
            item: item
        )
        return SampleBeverageEntry(item: item, log: log)
    }

    private static func makeInedit(isEnglish: Bool) -> SampleBeverageEntry {
        let roomName = PreviewSampleLoader.localizedStorageName(for: .roomTemp, isEnglish: isEnglish)
        let metadata = BeerSpecificMetadata(
            beerStyle: isEnglish ? "Witbier / White Ale" : "プレミアム・ホワイトビア",
            ibu: "11"
        )
        let item = BeverageItem(
            name: "Inedit Damm",
            producer: "Damm",
            category: .beer,
            region: isEnglish ? "Barcelona, Spain" : "バルセロナ, スペイン",
            vintage: "2026",
            alcoholByVolume: 4.8,
            price: 850,
            storageLocation: roomName,
            gridRow: 1,
            gridColumn: 1,
            imageDatas: imageDataList(named: "sample_beer_1"),
            specificMetadataJSON: SampleDataCodec.encodeJSON(metadata)
        )
        let log = TastingLog(
            date: Date().addingTimeInterval(-86400 * 6),
            rating: 4.3,
            appearanceNotes: isEnglish ? "Golden" : "ゴールデン",
            appearanceColorHex: "#EBC733",
            aromaTags: isEnglish ? ["Citrus", "Grapefruit", "Tropical Fruit", "Green Apple"] : ["シトラス", "グレープフルーツ", "トロピカルフルーツ", "青りんご"],
            sweetness: 2.5,
            saltiness: 0.0,
            acidity: 3.0,
            bitterness: 3.5,
            umami: 2.5,
            tannin: nil,
            body: 3.5,
            balanceTags: isEnglish ? ["Smooth", "Dry"] : ["スムーズな", "ドライな"],
            finishLength: 3.8,
            isCostEffective: true,
            isWillingToRepeat: true,
            hasAgingPotential: false,
            memo: isEnglish ? "Champagne-like sophistication, easy to pair with culinary dishes." : "シャンパンのように華やかで、食事に合わせやすいプレミアム・ホワイトビール。",
            isEvaluated: true,
            item: item
        )
        return SampleBeverageEntry(item: item, log: log)
    }
}

// MARK: - Preview Sample Data

/// SwiftUI #Preview 用の共通サンプルデータおよびインメモリ ModelContainer
@MainActor
public enum PreviewSampleData {
    /// 全モデル（BeverageItem / TastingLog / StorageLocation）とサンプルデータを含むコンテナ
    public static var container: ModelContainer {
        let schema = Schema([
            BeverageItem.self,
            TastingLog.self,
            StorageLocation.self
        ])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)

        do {
            let container = try ModelContainer(for: schema, configurations: [configuration])
            populateSampleData(into: container.mainContext)
            return container
        } catch {
            fatalError("Failed to create Preview ModelContainer: \(error)")
        }
    }

    /// 各種カード・単体ビューのプレビューで即座に使える代表的なデータセット
    public struct SampleBundle {
        public let wineItem: BeverageItem
        public let wineLog: TastingLog
        public let sakeItem: BeverageItem
        public let sakeLog: TastingLog
        public let beerItem: BeverageItem
        public let beerLog: TastingLog
        public let blindWineLog: TastingLog
        public let blindSakeLog: TastingLog
        public let blindBeerLog: TastingLog
        public let cellarLocation: StorageLocation
        public let fridgeLocation: StorageLocation
    }

    /// 単体ビュー（TastingCardShareView や Radar / Matrix カード等）向けのサンプル取得
    public static func makeSampleBundle() -> SampleBundle {
        let calendar = Calendar.current
        let now = Date()
        let sampleImage = generatePlaceholderBottleImageData()

        let cellar = StorageLocation(
            name: "自宅ワインセラー",
            type: .cellar,
            memo: "14℃設定・長期熟成用",
            isGridEnabled: true,
            gridRows: 4,
            gridColumns: 6
        )

        let fridge = StorageLocation(
            name: "日本酒・ビール用冷蔵庫",
            type: .refrigerator,
            memo: "チルド室 2℃",
            isGridEnabled: false
        )

        let wineMetaJSON = SampleDataCodec.encodeJSON(
            WineSpecificMetadata(
                wineType: "赤",
                grapeVarieties: "カベルネ・ソーヴィニヨン 85%, メルロー 15%",
                blendComponents: [
                    BlendComponent(variety: "カベルネ・ソーヴィニヨン", percentage: 85),
                    BlendComponent(variety: "メルロー", percentage: 15)
                ],
                appellation: "Margaux AOC"
            )
        )

        let wineItem = BeverageItem(
            name: "Château Margaux 2015",
            producer: "Château Margaux",
            category: .wine,
            region: "ボルドー, フランス",
            vintage: "2015",
            alcoholByVolume: 13.5,
            price: 120000,
            storageLocation: cellar.name,
            purchaseDate: calendar.date(byAdding: .month, value: -6, to: now),
            gridRow: 1,
            gridColumn: 2,
            imageDatas: sampleImage.map { [$0] },
            isBackgroundRemoved: true,
            specificMetadataJSON: wineMetaJSON
        )

        let wineLog = TastingLog(
            date: now,
            rating: 4.8,
            appearanceNotes: "深みのあるルビーレッド",
            appearanceColorHex: "#80182B",
            aromaTags: ["カシス", "ヴァニラ", "杉", "スミレ"],
            sweetness: 2.0,
            saltiness: 1.0,
            acidity: 4.0,
            bitterness: 2.0,
            umami: 3.0,
            tannin: 4.5,
            body: 4.6,
            balanceTags: ["豊潤な", "エレガント"],
            finishLength: 4.9,
            isCostEffective: false,
            isWillingToRepeat: true,
            hasAgingPotential: true,
            pairing: "和牛フィレのロッシーニ風",
            memo: "圧倒的な気品と複雑味。きめ細やかなタンニンが長い余韻へと続く。",
            isEvaluated: true,
            item: wineItem
        )

        let sakeMetaJSON = SampleDataCodec.encodeJSON(
            SakeSpecificMetadata(
                specificName: "純米大吟醸",
                riceVariety: "山田錦",
                polishingRate: "35%",
                sakeMeterValue: "+1.0"
            )
        )

        let sakeItem = BeverageItem(
            name: "十四代 七垂二十貫",
            producer: "高木酒造",
            category: .sake,
            region: "山形県",
            vintage: "2026BY",
            alcoholByVolume: 15.0,
            price: 38000,
            storageLocation: fridge.name,
            purchaseDate: calendar.date(byAdding: .day, value: -14, to: now),
            imageDatas: sampleImage.map { [$0] },
            isBackgroundRemoved: true,
            specificMetadataJSON: sakeMetaJSON
        )

        let sakeLog = TastingLog(
            date: calendar.date(byAdding: .day, value: -3, to: now) ?? now,
            rating: 4.9,
            appearanceNotes: "クリスタルで透明感のある輝き",
            appearanceColorHex: "#F5F3E7",
            aromaTags: ["白桃", "メロン", "和三盆"],
            sweetness: 3.6,
            saltiness: 1.0,
            acidity: 3.2,
            bitterness: 1.5,
            umami: 4.2,
            tannin: nil,
            body: 3.5,
            balanceTags: ["芳醇", "滑らか"],
            finishLength: 4.5,
            isCostEffective: false,
            isWillingToRepeat: true,
            hasAgingPotential: false,
            pairing: "真鯛の昆布締め",
            memo: "雑味が一切なく、透明感のある甘みと綺麗な酸が調和する。",
            isEvaluated: true,
            item: sakeItem
        )

        let beerMetaJSON = SampleDataCodec.encodeJSON(
            BeerSpecificMetadata(
                beerStyle: "West Coast IPA",
                ibu: "65"
            )
        )

        let beerItem = BeverageItem(
            name: "Pliny the Elder",
            producer: "Russian River Brewing",
            category: .beer,
            region: "カリフォルニア, アメリカ",
            vintage: "2026/10",
            alcoholByVolume: 8.0,
            price: 1400,
            storageLocation: fridge.name,
            purchaseDate: calendar.date(byAdding: .day, value: -7, to: now),
            imageDatas: sampleImage.map { [$0] },
            isBackgroundRemoved: false,
            specificMetadataJSON: beerMetaJSON
        )

        let beerLog = TastingLog(
            date: calendar.date(byAdding: .day, value: -7, to: now) ?? now,
            rating: 4.5,
            appearanceNotes: "澄んだゴールデンアンバー",
            appearanceColorHex: "#D98A2B",
            aromaTags: ["グレープフルーツ", "松脂", "パッションフルーツ"],
            sweetness: 2.0,
            saltiness: 1.2,
            acidity: 3.0,
            bitterness: 4.5,
            umami: 2.2,
            tannin: nil,
            body: 3.4,
            balanceTags: ["キレがある", "爽快"],
            finishLength: 4.0,
            isCostEffective: true,
            isWillingToRepeat: true,
            hasAgingPotential: false,
            pairing: "スパイシーチキンウィング",
            memo: "鮮烈なホップのアロマとクリーンでドライな苦味のキレが心地よい。",
            isEvaluated: true,
            item: beerItem
        )

        let blindWinePayloadJSON = SampleDataCodec.encodeJSON(
            BlindTastingPayload(
                guessedWineBlend: [
                    BlendComponent(variety: "カベルネ・ソーヴィニヨン", percentage: 80),
                    BlendComponent(variety: "メルロー", percentage: 20)
                ],
                guessedWineRegion: "フランス, ボルドー",
                accuracyScore: 85,
                reflectionMemo: "カシスとスミレ、しっかりしたタンニンからボルドーと推理。"
            )
        )

        let blindWineLog = TastingLog(
            date: calendar.date(byAdding: .day, value: -20, to: now) ?? now,
            rating: 4.6,
            appearanceNotes: "ガーネット",
            appearanceColorHex: "#7A1C2E",
            aromaTags: ["カシス", "スミレ"],
            sweetness: 2.0,
            saltiness: 0.5,
            acidity: 3.8,
            bitterness: 2.2,
            umami: 2.5,
            tannin: 4.2,
            body: 4.3,
            balanceTags: ["エレガント"],
            finishLength: 4.2,
            memo: "ブラインド検証ログ",
            isEvaluated: true,
            isBlind: true,
            guessedVariety: "カベルネ・ソーヴィニヨン / メルロー",
            guessedRegion: "フランス, ボルドー",
            blindAccuracyScore: 85,
            blindDataJSON: blindWinePayloadJSON,
            item: wineItem
        )

        let blindSakePayloadJSON = SampleDataCodec.encodeJSON(
            BlindTastingPayload(
                guessedSakeSpecificName: "純米大吟醸",
                guessedSakeRiceVariety: "山田錦",
                guessedSakeRegion: "日本, 山形県",
                accuracyScore: 100,
                reflectionMemo: "華やかな果実香と上品な甘みから純米大吟醸・山田錦と的中。"
            )
        )

        let blindSakeLog = TastingLog(
            date: calendar.date(byAdding: .day, value: -10, to: now) ?? now,
            rating: 4.8,
            appearanceNotes: "透明",
            appearanceColorHex: "#F5F3E7",
            aromaTags: ["白桃", "メロン"],
            sweetness: 3.5,
            saltiness: 0.5,
            acidity: 3.0,
            bitterness: 1.5,
            umami: 4.0,
            tannin: nil,
            body: 3.5,
            balanceTags: ["芳醇"],
            finishLength: 4.4,
            memo: "ブラインド検証ログ",
            isEvaluated: true,
            isBlind: true,
            guessedVariety: "純米大吟醸 · 山田錦",
            guessedRegion: "日本, 山形県",
            blindAccuracyScore: 100,
            blindDataJSON: blindSakePayloadJSON,
            item: sakeItem
        )

        let blindBeerPayloadJSON = SampleDataCodec.encodeJSON(
            BlindTastingPayload(
                guessedBeerStyle: "IPA",
                guessedBeerRegion: "アメリカ",
                accuracyScore: 60,
                reflectionMemo: "柑橘と苦味が強くIPA系と予想。"
            )
        )

        let blindBeerLog = TastingLog(
            date: calendar.date(byAdding: .day, value: -5, to: now) ?? now,
            rating: 4.4,
            appearanceNotes: "ゴールデン",
            appearanceColorHex: "#D98A2B",
            aromaTags: ["グレープフルーツ", "松脂"],
            sweetness: 2.0,
            saltiness: 0.5,
            acidity: 3.0,
            bitterness: 4.5,
            umami: 2.0,
            tannin: nil,
            body: 3.4,
            balanceTags: ["爽快"],
            finishLength: 3.8,
            memo: "ブラインド検証ログ",
            isEvaluated: true,
            isBlind: true,
            guessedVariety: "IPA",
            guessedRegion: "アメリカ",
            blindAccuracyScore: 60,
            blindDataJSON: blindBeerPayloadJSON,
            item: beerItem
        )

        return SampleBundle(
            wineItem: wineItem,
            wineLog: wineLog,
            sakeItem: sakeItem,
            sakeLog: sakeLog,
            beerItem: beerItem,
            beerLog: beerLog,
            blindWineLog: blindWineLog,
            blindSakeLog: blindSakeLog,
            blindBeerLog: blindBeerLog,
            cellarLocation: cellar,
            fridgeLocation: fridge
        )
    }

    // MARK: - Private Helpers

    private static func populateSampleData(into context: ModelContext) {
        let bundle = makeSampleBundle()

        context.insert(bundle.cellarLocation)
        context.insert(bundle.fridgeLocation)

        context.insert(bundle.wineItem)
        context.insert(bundle.wineLog)
        context.insert(bundle.blindWineLog)

        context.insert(bundle.sakeItem)
        context.insert(bundle.sakeLog)
        context.insert(bundle.blindSakeLog)

        context.insert(bundle.beerItem)
        context.insert(bundle.beerLog)
        context.insert(bundle.blindBeerLog)
    }

    private static func generatePlaceholderBottleImageData() -> Data? {
        let size = CGSize(width: 300, height: 600)
        let renderer = UIGraphicsImageRenderer(size: size)
        let image = renderer.image { _ in
            UIColor(red: 0.16, green: 0.06, blue: 0.09, alpha: 1.0).setFill()
            UIBezierPath(roundedRect: CGRect(x: 90, y: 150, width: 120, height: 410), cornerRadius: 20).fill()

            UIRectFill(CGRect(x: 118, y: 50, width: 64, height: 105))

            UIColor(red: 0.85, green: 0.70, blue: 0.35, alpha: 1.0).setFill()
            UIBezierPath(roundedRect: CGRect(x: 118, y: 35, width: 64, height: 35), cornerRadius: 4).fill()

            UIColor(red: 0.95, green: 0.93, blue: 0.88, alpha: 1.0).setFill()
            UIBezierPath(roundedRect: CGRect(x: 100, y: 240, width: 100, height: 160), cornerRadius: 6).fill()
        }
        return image.jpegData(compressionQuality: 0.85)
    }
}
