//
//  LogFilterSheet.swift
//  Kikisake
//

import SwiftUI
import SwiftData

/// Filter configuration sheet shared across log list/timeline and collection book views.
public struct LogFilterSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var viewModel: LogViewModel
    private let collectionViewModel: CollectionViewModel
    private let allLogs: [TastingLog]
    private let currentCollectionCategory: BeverageCategory
    private let isPro: Bool

    public init(
        viewModel: LogViewModel,
        collectionViewModel: CollectionViewModel = CollectionViewModel(),
        allLogs: [TastingLog] = [],
        currentCollectionCategory: BeverageCategory = .wine,
        isPro: Bool = AppState.shared.isProVersion
    ) {
        self.viewModel = viewModel
        self.collectionViewModel = collectionViewModel
        self.allLogs = allLogs
        self.currentCollectionCategory = currentCollectionCategory
        self.isPro = isPro
    }

    private var availableColorOptions: [ColorOption] {
        TastingOptions.colorOptions(for: viewModel.selectedCategoryFilter, wineType: viewModel.wineTypeFilter)
    }

    private var availableAromaTags: [String] {
        let categories = TastingOptions.aromaCategories(for: viewModel.selectedCategoryFilter, wineType: viewModel.wineTypeFilter)
        return categories.flatMap(\.tags).map(\.name)
    }

    private var wineGrapeVarietyOptions: [String] {
        let otherLabel = String(localized: "その他")
        return BeveragePresetOptions.grapeVarieties.filter { $0 != otherLabel }
    }

    private var sakeRiceVarietyOptions: [String] {
        let otherLabel = String(localized: "その他")
        return BeveragePresetOptions.riceVarieties.filter { $0 != otherLabel }
    }

    private var beerStyleOptions: [String] {
        let otherLabel = String(localized: "その他")
        return BeveragePresetOptions.beerStyles.filter { $0 != otherLabel }
    }

    private var effectiveCollectionCategory: BeverageCategory {
        viewModel.collectionCategoryFilter ?? currentCollectionCategory
    }

    private var availableBadgeGroups: [RegionBadgeGroup] {
        RegionAchievementEvaluator.groups(for: effectiveCollectionCategory)
    }

    private var availableCollectionRegions: [String] {
        let baseRegions = collectionViewModel.availableRegions(for: effectiveCollectionCategory, isPro: isPro)
        guard !viewModel.collectionSelectedBadgeGroups.isEmpty else {
            return baseRegions
        }
        let groupRegions = Set(
            availableBadgeGroups
                .filter { viewModel.collectionSelectedBadgeGroups.contains($0.name) }
                .flatMap(\.regions)
        )
        return baseRegions.filter { groupRegions.contains($0) }
    }

    private var availableCollectionTargetElements: [String] {
        var seen = Set<String>()
        var ordered: [String] = []

        let regionsToCheck: [String] = if !viewModel.collectionSelectedRegions.isEmpty {
            Array(viewModel.collectionSelectedRegions)
        } else if !viewModel.collectionSelectedBadgeGroups.isEmpty {
            Array(Set(
                availableBadgeGroups
                    .filter { viewModel.collectionSelectedBadgeGroups.contains($0.name) }
                    .flatMap(\.regions)
            ))
        } else if !viewModel.collectionRegionFilter.isEmpty {
            [viewModel.collectionRegionFilter]
        } else {
            [""]
        }

        for region in regionsToCheck {
            let elements = collectionViewModel.availableTargetElements(
                for: effectiveCollectionCategory,
                isPro: isPro,
                region: region
            )
            for element in elements where seen.insert(element).inserted {
                ordered.append(element)
            }
        }
        return ordered
    }

    /// ログフィルターで選択可能な地域グループ（「旧世界」「東日本」など）
    private var selectableLogRegionGroups: [RegionBadgeGroup] {
        if let category = viewModel.selectedCategoryFilter {
            return RegionAchievementEvaluator.groups(for: category)
        }
        var seen = Set<String>()
        var ordered: [RegionBadgeGroup] = []
        for category in BeverageCategory.allCases {
            for group in RegionAchievementEvaluator.groups(for: category) where seen.insert(group.name).inserted {
                ordered.append(group)
            }
        }
        return ordered
    }

    /// ログフィルターで選択可能な2段階生産地リスト
    private var selectableLogRegionHierarchies: [RegionHierarchy] {
        if let category = viewModel.selectedCategoryFilter {
            return RegionPresetOptions.regions(for: category)
        }
        var seen = Set<String>()
        var ordered: [RegionHierarchy] = []
        for category in BeverageCategory.allCases {
            for hierarchy in RegionPresetOptions.regions(for: category) where seen.insert(hierarchy.parent).inserted {
                ordered.append(hierarchy)
            }
        }
        return ordered
    }

    /// 現在選択中の生産地または地域グループの表示テキスト
    private var currentLogRegionDisplayText: String {
        if let group = viewModel.selectedRegionGroup {
            return "\(group.name)（地域グループ）"
        }
        if !viewModel.regionFilter.isEmpty {
            return viewModel.regionFilter
        }
        if let first = viewModel.selectedRegions.first {
            return first
        }
        return ""
    }

    public var body: some View {
        NavigationStack {
            Form {
                if viewModel.selectedSection == .collectionBook {
                    collectionFilterSections
                } else {
                    logFilterSections
                }

                Section {
                    Button(role: .destructive) {
                        viewModel.resetCurrentSectionFilters()
                    } label: {
                        HStack {
                            Spacer()
                            Text("すべてのフィルターをリセット")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                    .disabled(!viewModel.hasActiveCurrentSectionFilters)
                }
            }
            .navigationTitle(viewModel.selectedSection == .collectionBook ? "図鑑フィルター" : "フィルターと並び替え")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("完了") {
                        dismiss()
                    }
                    .fontWeight(.bold)
                }
            }
        }
    }

    // MARK: - Collection Book Filters

    @ViewBuilder
    private var collectionFilterSections: some View {
        Section("酒種 (カテゴリ)") {
            Picker("酒種", selection: Binding(
                get: { viewModel.collectionCategoryFilter },
                set: { newValue in
                    viewModel.collectionCategoryFilter = newValue
                    viewModel.collectionSelectedBadgeGroups.removeAll()
                    viewModel.collectionSelectedRegions.removeAll()
                    viewModel.collectionSelectedTargetElements.removeAll()
                    viewModel.collectionRegionFilter = ""
                    viewModel.collectionTargetRegions = []
                    viewModel.collectionTargetElementFilter = ""
                }
            )) {
                Text("現在のタブ (\(currentCollectionCategory.displayName))").tag(BeverageCategory?.none)
                ForEach(BeverageCategory.allCases, id: \.self) { category in
                    Text(category.displayName).tag(BeverageCategory?.some(category))
                }
            }
        }

        Section {
            ForEach(availableBadgeGroups) { group in
                let isSelected = viewModel.collectionSelectedBadgeGroups.contains(group.name)
                Button {
                    toggleBadgeGroup(group.name)
                } label: {
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(group.name)
                                .foregroundStyle(.primary)
                            Text(group.regions.joined(separator: "・"))
                                .font(.caption2)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }
                        Spacer()
                        if isSelected {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(Color.accentColor)
                        } else {
                            Image(systemName: "circle")
                                .foregroundStyle(Color(.systemGray3))
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        } header: {
            HStack {
                Text("バッジ区分・産地グループ（複数選択可）")
                Spacer()
                if !viewModel.collectionSelectedBadgeGroups.isEmpty {
                    Button("解除") {
                        viewModel.collectionSelectedBadgeGroups.removeAll()
                        viewModel.collectionTargetRegions = []
                    }
                    .font(.caption)
                }
            }
        }

        Section {
            ForEach(availableCollectionRegions, id: \.self) { region in
                let isSelected = isCollectionRegionSelected(region)
                Button {
                    toggleCollectionRegion(region)
                } label: {
                    HStack {
                        Text(region)
                            .foregroundStyle(.primary)
                        Spacer()
                        if isSelected {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(Color.accentColor)
                        } else {
                            Image(systemName: "circle")
                                .foregroundStyle(Color(.systemGray3))
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        } header: {
            HStack {
                Text("産地（複数選択可）")
                Spacer()
                if !viewModel.collectionSelectedRegions.isEmpty || !viewModel.collectionRegionFilter.isEmpty {
                    Button("解除") {
                        viewModel.collectionSelectedRegions.removeAll()
                        viewModel.collectionRegionFilter = ""
                        viewModel.collectionTargetRegions = []
                    }
                    .font(.caption)
                }
            }
        }

        Section {
            ForEach(availableCollectionTargetElements, id: \.self) { element in
                let isSelected = isCollectionElementSelected(element)
                Button {
                    toggleCollectionElement(element)
                } label: {
                    HStack {
                        Text(element)
                            .foregroundStyle(.primary)
                        Spacer()
                        if isSelected {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(Color.accentColor)
                        } else {
                            Image(systemName: "circle")
                                .foregroundStyle(Color(.systemGray3))
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        } header: {
            HStack {
                Text("品種・米・スタイル（複数選択可）")
                Spacer()
                if !viewModel.collectionSelectedTargetElements.isEmpty || !viewModel.collectionTargetElementFilter.isEmpty {
                    Button("解除") {
                        viewModel.collectionSelectedTargetElements.removeAll()
                        viewModel.collectionTargetElementFilter = ""
                    }
                    .font(.caption)
                }
            }
        }
    }

    // MARK: - Log Filters

    @ViewBuilder
    private var logFilterSections: some View {
        Section("酒種 (カテゴリ)") {
            Picker("酒種を選択", selection: Binding(
                get: { viewModel.selectedCategoryFilter },
                set: { newValue in
                    viewModel.selectedCategoryFilter = newValue
                    viewModel.selectedRegionGroup = nil
                    viewModel.selectedRegions.removeAll()
                    viewModel.regionFilter = ""
                    viewModel.wineGrapeVarietyFilter = ""
                    viewModel.sakeRiceVarietyFilter = ""
                    viewModel.beerStyleFilter = ""
                }
            )) {
                Text("すべて").tag(BeverageCategory?.none)
                ForEach(BeverageCategory.allCases, id: \.self) { category in
                    Text(category.displayName).tag(BeverageCategory?.some(category))
                }
            }
            .pickerStyle(.segmented)
        }

        Section("基本情報") {
            TextField("生産者 / 蔵元 / ブルワリー", text: $viewModel.producerFilter)
            TextField("ヴィンテージ / 製造年月 (例: 2020)", text: $viewModel.vintageFilter)
        }

        Section("固有詳細条件") {
            switch viewModel.selectedCategoryFilter {
            case .none:
                Picker("ワインタイプ", selection: $viewModel.wineTypeFilter) {
                    ForEach(["すべて", "赤", "白", "ロゼ", "オレンジ", "スパークリング"], id: \.self) {
                        Text($0).tag($0)
                    }
                }

                Picker("日本酒 特定名称", selection: $viewModel.sakeSpecificNameFilter) {
                    ForEach(["すべて", "純米大吟醸", "純米吟醸", "大吟醸", "特別純米", "純米", "本醸造"], id: \.self) {
                        Text($0 == "純米" ? "純米酒" : $0).tag($0)
                    }
                }

                presetFilterMenuRow(
                    title: "ビアスタイル",
                    selection: $viewModel.beerStyleFilter,
                    options: beerStyleOptions
                )

                Text("ブドウ品種・使用米のプリセット絞り込みは、上の「酒種」を選択すると利用できます。")
                    .font(.caption)
                    .foregroundStyle(.secondary)

            case .wine:
                Picker("ワインタイプ", selection: $viewModel.wineTypeFilter) {
                    ForEach(["すべて", "赤", "白", "ロゼ", "オレンジ", "スパークリング"], id: \.self) {
                        Text($0).tag($0)
                    }
                }

                presetFilterMenuRow(
                    title: "ブドウ品種",
                    selection: $viewModel.wineGrapeVarietyFilter,
                    options: wineGrapeVarietyOptions
                )

            case .sake:
                Picker("日本酒 特定名称", selection: $viewModel.sakeSpecificNameFilter) {
                    ForEach(["すべて", "純米大吟醸", "純米吟醸", "大吟醸", "特別純米", "純米", "本醸造"], id: \.self) {
                        Text($0 == "純米" ? "純米酒" : $0).tag($0)
                    }
                }

                presetFilterMenuRow(
                    title: "使用米",
                    selection: $viewModel.sakeRiceVarietyFilter,
                    options: sakeRiceVarietyOptions
                )

            case .beer:
                presetFilterMenuRow(
                    title: "ビアスタイル",
                    selection: $viewModel.beerStyleFilter,
                    options: beerStyleOptions
                )
            }
        }

        Section("生産地") {
            HStack(spacing: 8) {
                Menu {
                    Button("指定なし") {
                        clearLogRegionSelection()
                    }

                    Section("地域グループでまとめて指定") {
                        ForEach(selectableLogRegionGroups) { group in
                            Button {
                                selectLogRegionGroup(group)
                            } label: {
                                if viewModel.selectedRegionGroup?.name == group.name {
                                    Label(group.name, systemImage: "checkmark")
                                } else {
                                    Text(group.name)
                                }
                            }
                        }
                    }

                    Section("国・都道府県から選択") {
                        ForEach(selectableLogRegionHierarchies) { hierarchy in
                            if hierarchy.children.isEmpty {
                                Button {
                                    selectSingleLogRegion(hierarchy.parent)
                                } label: {
                                    if viewModel.regionFilter == hierarchy.parent {
                                        Label(hierarchy.parent, systemImage: "checkmark")
                                    } else {
                                        Text(hierarchy.parent)
                                    }
                                }
                            } else {
                                Menu(hierarchy.parent) {
                                    Button {
                                        selectSingleLogRegion(hierarchy.parent)
                                    } label: {
                                        let labelText = String(format: String(localized: "%@ (全体)"), hierarchy.parent)
                                        if viewModel.regionFilter == hierarchy.parent {
                                            Label(labelText, systemImage: "checkmark")
                                        } else {
                                            Text(labelText)
                                        }
                                    }

                                    Divider()

                                    ForEach(hierarchy.children, id: \.self) { child in
                                        let fullRegion = "\(hierarchy.parent), \(child)"
                                        Button {
                                            selectSingleLogRegion(fullRegion)
                                        } label: {
                                            if viewModel.regionFilter == fullRegion {
                                                Label(child, systemImage: "checkmark")
                                            } else {
                                                Text(child)
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                } label: {
                    HStack {
                        Text(currentLogRegionDisplayText.isEmpty ? "指定なし（タップして選択）" : currentLogRegionDisplayText)
                            .foregroundStyle(currentLogRegionDisplayText.isEmpty ? .secondary : .primary)
                            .lineLimit(1)
                        Spacer()
                        Image(systemName: "chevron.up.chevron.down")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                if !currentLogRegionDisplayText.isEmpty {
                    Button {
                        clearLogRegionSelection()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.secondary)
                    }
                    .buttonStyle(.plain)
                }
            }
        }

        Section("スペック") {
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text("最低アルコール度数")
                        .font(.subheadline)
                    Spacer()
                    Text(viewModel.minAbv == nil ? "指定なし" : String(format: "%.1f %% 以上", viewModel.minAbv!))
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.accentColor)
                }

                Slider(
                    value: Binding(
                        get: { viewModel.minAbv ?? 0.0 },
                        set: { viewModel.minAbv = $0 == 0.0 ? nil : $0 }
                    ),
                    in: 0.0...20.0,
                    step: 0.5
                )
            }

            HStack {
                Text("上限価格")
                    .font(.subheadline)
                Spacer()
                TextField("円", value: $viewModel.maxPrice, format: .number)
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.trailing)
                    .frame(width: 100)
            }
        }

        Section("評価・テイスティングデータ") {
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text("最低評価 (スコア)")
                        .font(.subheadline)
                    Spacer()
                    Text(viewModel.selectedRatingFilter == nil ? "指定なし" : String(format: "★ %.1f 以上", viewModel.selectedRatingFilter!))
                        .font(.subheadline)
                        .fontWeight(.bold)
                        .foregroundStyle(Color.accentColor)
                }

                Slider(
                    value: Binding(
                        get: { viewModel.selectedRatingFilter ?? 1.0 },
                        set: { viewModel.selectedRatingFilter = $0 }
                    ),
                    in: 1.0...5.0,
                    step: 0.5
                )
                .tint(.yellow)
            }

            Picker("外観・色調", selection: $viewModel.appearanceNoteFilter) {
                Text("指定なし").tag("")
                ForEach(availableColorOptions) { option in
                    Text(option.name).tag(option.name)
                }
            }
            .pickerStyle(.menu)

            Picker("香りタグ", selection: $viewModel.aromaTagFilter) {
                Text("指定なし").tag("")
                ForEach(availableAromaTags, id: \.self) { tag in
                    Text(tag).tag(tag)
                }
            }
            .pickerStyle(.menu)

            Picker("味わい・バランス表現", selection: $viewModel.balanceTagFilter) {
                Text("指定なし").tag("")
                ForEach(TastingOptions.balanceOptions, id: \.self) { option in
                    Text(option).tag(option)
                }
            }
            .pickerStyle(.menu)
        }

        Section("特徴・評価フラグ") {
            Toggle("コスパが高い", isOn: boolFlagBinding(\.filterCostEffective))
            Toggle("リピート意向あり", isOn: boolFlagBinding(\.filterWillingToRepeat))
            Toggle("熟成ポテンシャルあり", isOn: boolFlagBinding(\.filterAgingPotential))
        }

        Section("並び替え (ソート)") {
            Picker("表示順序", selection: $viewModel.sortOrder) {
                ForEach(LogSortOrder.allCases, id: \.self) { order in
                    Text(order.displayName).tag(order)
                }
            }
            .pickerStyle(.menu)
        }
    }

    // MARK: - Selection Helpers

    private func presetFilterMenuRow(
        title: String,
        selection: Binding<String>,
        options: [String]
    ) -> some View {
        HStack(spacing: 8) {
            Text(title)
            Spacer()
            Menu {
                Button("指定なし") {
                    selection.wrappedValue = ""
                }
                ForEach(options, id: \.self) { option in
                    Button {
                        selection.wrappedValue = option
                    } label: {
                        if selection.wrappedValue == option {
                            Label(option, systemImage: "checkmark")
                        } else {
                            Text(option)
                        }
                    }
                }
            } label: {
                HStack(spacing: 4) {
                    Text(selection.wrappedValue.isEmpty ? "指定なし" : selection.wrappedValue)
                        .foregroundStyle(selection.wrappedValue.isEmpty ? .secondary : .primary)
                        .lineLimit(1)
                    Image(systemName: "chevron.up.chevron.down")
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }

            if !selection.wrappedValue.isEmpty {
                Button {
                    selection.wrappedValue = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func selectLogRegionGroup(_ group: RegionBadgeGroup) {
        viewModel.selectedRegionGroup = group
        viewModel.selectedRegions.removeAll()
        viewModel.regionFilter = ""
    }

    private func selectSingleLogRegion(_ region: String) {
        viewModel.selectedRegionGroup = nil
        viewModel.selectedRegions.removeAll()
        viewModel.regionFilter = region
    }

    private func clearLogRegionSelection() {
        viewModel.selectedRegionGroup = nil
        viewModel.selectedRegions.removeAll()
        viewModel.regionFilter = ""
    }

    private func toggleBadgeGroup(_ groupName: String) {
        if viewModel.collectionSelectedBadgeGroups.contains(groupName) {
            viewModel.collectionSelectedBadgeGroups.remove(groupName)
        } else {
            viewModel.collectionSelectedBadgeGroups.insert(groupName)
        }
        viewModel.collectionTargetRegions = []
    }

    private func isCollectionRegionSelected(_ region: String) -> Bool {
        viewModel.collectionSelectedRegions.contains(region) || viewModel.collectionRegionFilter == region
    }

    private func toggleCollectionRegion(_ region: String) {
        if !viewModel.collectionRegionFilter.isEmpty {
            viewModel.collectionSelectedRegions.insert(viewModel.collectionRegionFilter)
            viewModel.collectionRegionFilter = ""
        }
        if viewModel.collectionSelectedRegions.contains(region) {
            viewModel.collectionSelectedRegions.remove(region)
        } else {
            viewModel.collectionSelectedRegions.insert(region)
        }
        viewModel.collectionTargetRegions = []
    }

    private func isCollectionElementSelected(_ element: String) -> Bool {
        viewModel.collectionSelectedTargetElements.contains(element) || viewModel.collectionTargetElementFilter == element
    }

    private func toggleCollectionElement(_ element: String) {
        if !viewModel.collectionTargetElementFilter.isEmpty {
            viewModel.collectionSelectedTargetElements.insert(viewModel.collectionTargetElementFilter)
            viewModel.collectionTargetElementFilter = ""
        }
        if viewModel.collectionSelectedTargetElements.contains(element) {
            viewModel.collectionSelectedTargetElements.remove(element)
        } else {
            viewModel.collectionSelectedTargetElements.insert(element)
        }
    }

    private func boolFlagBinding(_ keyPath: ReferenceWritableKeyPath<LogViewModel, Bool?>) -> Binding<Bool> {
        Binding(
            get: { viewModel[keyPath: keyPath] ?? false },
            set: { viewModel[keyPath: keyPath] = $0 ? true : nil }
        )
    }
}

#Preview {
    LogFilterSheet(viewModel: LogViewModel())
        .modelContainer(PreviewSampleData.container)
}
