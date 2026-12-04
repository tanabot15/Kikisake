//
//  UseCases.swift
//  Kikisake
//
//  Created by Kenichiro Suzuki on 2026/12/04.
//

import Foundation
import os

// MARK: - Analytics

/// 味わいプロファイルの平均値集計結果
public struct AverageTasteProfile: Equatable, Sendable {
    public let sweetness: Double
    public let saltiness: Double
    public let acidity: Double
    public let bitterness: Double
    public let umami: Double
    public let tannin: Double
    public let body: Double
    public let finishLength: Double

    public static let zero = AverageTasteProfile(
        sweetness: 0,
        saltiness: 0,
        acidity: 0,
        bitterness: 0,
        umami: 0,
        tannin: 0,
        body: 0,
        finishLength: 0
    )
}

/// 分析画面向けの各種統計・集計ロジックを提供するユースケース
public struct CalculateAnalyticsUseCase {
    public init() {}

    /// 酒種ごとの飲酒比率（件数ベース）を計算する
    public func calculateCategoryRatio(from logs: [TastingLog]) -> [BeverageCategory: Int] {
        var counts = Dictionary(uniqueKeysWithValues: BeverageCategory.allCases.map { ($0, 0) })

        for log in logs {
            guard let category = log.item?.category else { continue }
            counts[category, default: 0] += 1
        }

        return counts
    }

    /// 味わいプロファイルの平均値を計算する
    public func calculateAverageTasteProfile(from logs: [TastingLog]) -> AverageTasteProfile {
        guard !logs.isEmpty else { return .zero }

        var totals = TasteTotals()

        for log in logs {
            totals.add(log)
        }

        let logCount = Double(logs.count)
        // tannin は nil を除外した有効件数で平均を算出する
        let averageTannin = totals.tanninCount > 0 ? (totals.tannin / Double(totals.tanninCount)) : 0.0

        return AverageTasteProfile(
            sweetness: totals.sweetness / logCount,
            saltiness: totals.saltiness / logCount,
            acidity: totals.acidity / logCount,
            bitterness: totals.bitterness / logCount,
            umami: totals.umami / logCount,
            tannin: averageTannin,
            body: totals.body / logCount,
            finishLength: totals.finishLength / logCount
        )
    }
}

private struct TasteTotals {
    var sweetness = 0.0
    var saltiness = 0.0
    var acidity = 0.0
    var bitterness = 0.0
    var umami = 0.0
    var tannin = 0.0
    var tanninCount = 0
    var body = 0.0
    var finishLength = 0.0

    mutating func add(_ log: TastingLog) {
        sweetness += log.sweetness
        saltiness += log.saltiness
        acidity += log.acidity
        bitterness += log.bitterness
        umami += log.umami
        if let tanninValue = log.tannin {
            tannin += tanninValue
            tanninCount += 1
        }
        body += log.body
        finishLength += log.finishLength
    }
}

// MARK: - Beverage Consumption

/// 在庫ボトルを開けて消費し、テイスティングログ作成へスムーズに連携するユースケース
public struct ConsumeBeverageUseCase {
    public init() {}

    /// 指定された在庫アイテムの消費処理を行いログを記録可能にする
    public func executeConsumption(for item: BeverageItem) throws {
        AppLogger.general.info("Opened bottle: \(item.name, privacy: .public)")
    }
}
