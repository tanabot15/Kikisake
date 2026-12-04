//
//  MasterCatalogOptions.swift
//  Kikisake
//
//  Created by Kenichiro Suzuki on 2026/12/04.
//

import Foundation

// MARK: - Beverage Preset Options

/// ワイン品種・日本酒使用米・ビアスタイルの選択肢マスター
public enum BeveragePresetOptions {
    /// 主要およびマイナーブドウ品種（ワイン）
    public static let grapeVarieties: [String] = [
        // メジャー黒ブドウ
        String(localized: "カベルネ・ソーヴィニヨン"),
        String(localized: "メルロ"),
        String(localized: "ピノ・ノワール"),
        String(localized: "シラー / シラーズ"),
        String(localized: "カベルネ・フラン"),
        String(localized: "プティ・ヴェルド"),
        String(localized: "マルベック"),
        String(localized: "テンプラニーリョ"),
        String(localized: "ガルナッチャ / グレナッシュ"),
        String(localized: "サンジョヴェーゼ"),
        String(localized: "ネッビオーロ"),
        String(localized: "バルベラ"),
        String(localized: "ドルチェット"),
        String(localized: "アリアニコ"),
        String(localized: "ネグロアマーロ"),
        String(localized: "プリミティーヴォ / ジンファンデル"),
        String(localized: "コルヴィーナ"),
        String(localized: "ムールヴェードル"),
        String(localized: "カリニャン"),
        String(localized: "ガメイ"),
        String(localized: "カルメネール"),
        // マイナー・ローカル黒ブドウ
        String(localized: "タナ"),
        String(localized: "サグランド"),
        String(localized: "ネレッロ・マスカレーゼ"),
        String(localized: "フラッパート"),
        String(localized: "メンシア"),
        String(localized: "トゥーリガ・ナショナル"),
        String(localized: "ピノタージュ"),
        String(localized: "ブラウフランキッシュ"),
        String(localized: "ツヴァイゲルトレーベ"),
        String(localized: "サンローラン"),
        // メジャー白ブドウ
        String(localized: "シャルドネ"),
        String(localized: "ソーヴィニヨン・ブラン"),
        String(localized: "リースリング"),
        String(localized: "シュナン・ブラン"),
        String(localized: "セミヨン"),
        String(localized: "ヴィオニエ"),
        String(localized: "ピノ・グリ / ピノ-グリージョ"),
        String(localized: "ゲヴュルツトラミネール"),
        String(localized: "アルバリーニョ"),
        String(localized: "ミュスカデ"),
        String(localized: "ヴェルメンティーノ"),
        String(localized: "ガヴィ / コルテーゼ"),
        String(localized: "ピノ・ブラン"),
        String(localized: "シルヴァーナー"),
        // マイナー・ローカル白ブドウ
        String(localized: "シャスラ"),
        String(localized: "マルサンヌ"),
        String(localized: "ルーサンヌ"),
        String(localized: "グルナッシュ・ブラン"),
        String(localized: "ヴェルデホ"),
        String(localized: "ゴデーリョ"),
        String(localized: "トッビーア / フルラノ"),
        String(localized: "グレーラ"),
        String(localized: "ガルガネガ"),
        String(localized: "レッチーナ"),
        String(localized: "ペコリーノ"),
        String(localized: "パッセリーナ"),
        // 日本の固有品種
        String(localized: "甲州"),
        String(localized: "マスカット・ベーリーA"),
        String(localized: "山葡萄"),
        String(localized: "ナイアガラ"),
        String(localized: "デラウェア"),
        String(localized: "コンコード"),
        String(localized: "清見"),
        String(localized: "その他")
    ]

    /// 酒造好適米・希少使用米（日本酒） - 図鑑と完全に同期
    public static let riceVarieties: [String] = [
        // 三大酒造好適米・主要米
        String(localized: "山田錦"),
        String(localized: "五百万石"),
        String(localized: "美山錦"),
        String(localized: "雄町"),
        String(localized: "愛山"),
        String(localized: "出羽燦々"),
        String(localized: "八反錦1号"),
        String(localized: "越淡麗"),
        String(localized: "秋田酒こまち"),
        String(localized: "吟の夢"),
        String(localized: "亀の尾"),
        // 全国の酒造好適米（都道府県別網羅）
        String(localized: "彗星"),
        String(localized: "吟風"),
        String(localized: "きたしずく"),
        String(localized: "華吹雪"),
        String(localized: "華想い"),
        String(localized: "豊盃"),
        String(localized: "吟烏帽子"),
        String(localized: "古城錦"),
        String(localized: "吟ぎんが"),
        String(localized: "ぎんおとめ"),
        String(localized: "結の香"),
        String(localized: "蔵の華"),
        String(localized: "吟のいろは"),
        String(localized: "美郷錦"),
        String(localized: "百田"),
        String(localized: "改良信交"),
        String(localized: "一穂積"),
        String(localized: "星あかり"),
        String(localized: "出羽の里"),
        String(localized: "雪女神"),
        String(localized: "酒未来"),
        String(localized: "山酒4号"),
        String(localized: "羽州誉"),
        String(localized: "龍の落とし子"),
        String(localized: "亀粋"),
        String(localized: "豊国"),
        String(localized: "夢の香"),
        String(localized: "福乃香"),
        String(localized: "ひたち錦"),
        String(localized: "渡船"),
        String(localized: "夢ささら"),
        String(localized: "ひとごこち"),
        String(localized: "とちぎ酒14"),
        String(localized: "若水"),
        String(localized: "舞風"),
        String(localized: "さけ武蔵"),
        String(localized: "総の舞"),
        String(localized: "楽風舞"),
        String(localized: "たかね錦"),
        String(localized: "一本〆"),
        String(localized: "菊水"),
        String(localized: "越神楽"),
        String(localized: "雄山錦"),
        String(localized: "富の香"),
        String(localized: "石川門"),
        String(localized: "石川酒68号"),
        String(localized: "さかほまれ"),
        String(localized: "越の雫"),
        String(localized: "九頭竜"),
        String(localized: "神力"),
        String(localized: "山恵錦"),
        String(localized: "しらかば錦"),
        String(localized: "ひだほまれ"),
        String(localized: "夢吟香"),
        String(localized: "神の穂"),
        String(localized: "伊勢錦"),
        String(localized: "玉栄"),
        String(localized: "吟吹雪"),
        String(localized: "滋賀渡船6号"),
        String(localized: "祝"),
        String(localized: "白鶴錦"),
        String(localized: "兵庫北錦"),
        String(localized: "山田穂"),
        String(localized: "兵庫錦"),
        String(localized: "渡船2号"),
        String(localized: "兵庫恋錦"),
        String(localized: "Hyogo Sake85"),
        String(localized: "但馬強力"),
        String(localized: "いにしえの舞"),
        String(localized: "神龍錦"),
        String(localized: "野条穂"),
        String(localized: "白菊"),
        String(localized: "露葉風"),
        String(localized: "なら酒1504"),
        String(localized: "強力"),
        String(localized: "佐香錦"),
        String(localized: "改良雄町"),
        String(localized: "縁の舞"),
        String(localized: "改良八反流"),
        String(localized: "神の舞"),
        String(localized: "赤磐雄町"),
        String(localized: "吟のさと"),
        String(localized: "八反35号"),
        String(localized: "千本錦"),
        String(localized: "萌えいぶき"),
        String(localized: "こいおまち"),
        String(localized: "西都の雫"),
        String(localized: "土佐麗"),
        String(localized: "風鳴子"),
        String(localized: "壽限無"),
        String(localized: "さがの華"),
        String(localized: "華錦"),
        String(localized: "はなかぐら"),
        String(localized: "ちほのまい"),
        // 食用米（飯米由来）
        String(localized: "ササニシキ"),
        String(localized: "一般米（食用米）"),
        String(localized: "その他")
    ]

    /// 主要およびディープなビアスタイル（ビール）
    public static let beerStyles: [String] = [
        // ラガー系
        String(localized: "ピルスナー"),
        String(localized: "ボヘミアン・ピルスナー"),
        String(localized: "アメリカン・ラガー"),
        String(localized: "デュンケル"),
        String(localized: "シュバルツ"),
        String(localized: "ボック"),
        String(localized: "ドッペルボック"),
        String(localized: "アイスボック"),
        String(localized: "ウィーン・ラガー"),
        String(localized: "メルツェン / オクトーバーフェスト"),
        String(localized: "ラオハス（燻製ビール）"),
        String(localized: "ケルシュ"),
        String(localized: "アルトビール"),
        // エール系：ペール / IPA
        String(localized: "イングリッシュ・ペールエール"),
        String(localized: "アメリカン・ペールエール"),
        String(localized: "ビター / ESB"),
        String(localized: "IPA"),
        String(localized: "イングリッシュ・IPA"),
        String(localized: "ダブルIPA（インペリアルIPA）"),
        String(localized: "トリプルIPA"),
        String(localized: "ヘイジーIPA"),
        String(localized: "セッションIPA"),
        String(localized: "ブラックIPA"),
        String(localized: "レッドIPA / ブラウンIPA"),
        String(localized: "ライIPA"),
        // エール系：ダーク / ストロング
        String(localized: "ポーター"),
        String(localized: "スタウト"),
        String(localized: "アイリッシュ・スタウト"),
        String(localized: "ミルクスタウト"),
        String(localized: "インペリアルスタウト"),
        String(localized: "パスク / ブラウンエール"),
        String(localized: "スコッチエール"),
        String(localized: "バーレイワイン"),
        String(localized: "オールドエール"),
        // ベルジャン / トラピスト系
        String(localized: "ベルジャン・ブロンド"),
        String(localized: "ベルジャン・デュペル"),
        String(localized: "ベルジャン・トリプル"),
        String(localized: "ベルジャン・クアドルペル"),
        String(localized: "セゾン"),
        String(localized: "ビア・ド・ガルド"),
        String(localized: "ランビック"),
        String(localized: "グース / フルーツ・ランビック（グーズ）"),
        String(localized: "ベルジャンホワイト（ヴィットビール）"),
        // サワー / ワイルドエール系
        String(localized: "サワーエール"),
        String(localized: "ゴーゼ"),
        String(localized: "ベルリーナー・ヴァイセ"),
        String(localized: "アメリカン・ワイルドエール"),
        String(localized: "フラダース・レッドエール"),
        // 小麦系その他
        String(localized: "ヴァイツェン（ヘーフェヴァイツェン）"),
        String(localized: "デュンケルヴァイツェン"),
        String(localized: "ヴァイツェンボック"),
        String(localized: "アメリカン・ウィート"),
        // その他・モダン
        String(localized: "フルーツビール"),
        String(localized: "ハーブ・スパイスビール"),
        String(localized: "エンバーエール"),
        String(localized: "セッションエール"),
        String(localized: "その他")
    ]
}

// MARK: - Region Preset Options

/// 階層型産地データの構造体
public struct RegionHierarchy: Identifiable, Hashable {
    public let id: UUID
    public let parent: String
    public let children: [String]

    public init(id: UUID = UUID(), parent: String, children: [String] = []) {
        self.id = id
        self.parent = parent
        self.children = children
    }
}

/// 共通の生産地プリセットプロバイダ
public enum RegionPresetOptions {
    private static func hierarchy(
        _ parent: LocalizedStringResource,
        children: [LocalizedStringResource] = []
    ) -> RegionHierarchy {
        RegionHierarchy(
            parent: String(localized: parent),
            children: children.map { String(localized: $0) }
        )
    }

    /// 酒種に応じた階層型生産地リストを取得
    public static func regions(for category: BeverageCategory) -> [RegionHierarchy] {
        switch category {
        case .wine: wineRegions
        case .sake: sakeRegions
        case .beer: beerRegions
        }
    }

    // MARK: Wine Regions

    private static let wineRegions: [RegionHierarchy] = [
        hierarchy("フランス", children: [
            "シャンパーニュ", "ブルゴーニュ", "ボージョレ", "ボルドー", "ロワール", "アルザス",
            "コート・デュ・ローヌ", "プロヴァンス", "ラングドック", "ルーション",
            "南西地方 (シュッド・ウエスト)", "ジュラ", "サヴォワ", "コルス (コルシカ)"
        ]),
        hierarchy("イタリア", children: [
            "ヴァッレ・ダオスタ", "ピエモンテ", "リグーリア", "ロンバルディア",
            "トレンティーノ・アルト・アディジェ", "ヴェネト", "フリウリ・ヴェネツィア・ジューリア",
            "エミリア・ロマーニャ", "トスカーナ", "ウンブリア", "マルケ", "ラツィオ",
            "アブルッツォ", "モリーゼ", "カンパーニア", "プーリア", "バジリカータ",
            "カラブリア", "シチリア", "サルデーニャ"
        ]),
        hierarchy("ドイツ", children: [
            "アール", "ミッテルライン", "モーゼル", "ラインガウ", "ナーエ", "ラインヘッセン",
            "ファルツ", "ヘッシシェ・ベルクシュトラーセ", "フランケン", "バーデン",
            "ヴュルテンベルク", "ザーレ・ウンストルート", "ザクセン"
        ]),
        hierarchy("スペイン", children: [
            "リオハ", "リベラ・デル・ドゥエロ", "ルエダ", "トロ", "ビエルソ", "リアス・バイシャス",
            "プリオラート", "ペネデス (カバ)", "ラ・マンチャ", "フミーリャ", "ヘレス (シェリー)"
        ]),
        hierarchy("ポルトガル", children: [
            "ミーニョ (ヴィーニョ・ヴェルデ)", "ドウロ (ポート)", "ダン", "バイラーダ",
            "リスボア", "セトゥーバル", "アレンテージョ", "マデイラ"
        ]),
        hierarchy("オーストリア", children: [
            "ニーダーエスターライヒ (ヴァッハウ / カンプタール)", "ブルゲンラント",
            "シュタイヤーマルク", "ウィーン"
        ]),
        hierarchy("スイス", children: [
            "ヴァレー", "ヴォー (ラヴォー)", "ジュネーヴ", "ティチーノ", "グラウビュンデン"
        ]),
        hierarchy("ハンガリー", children: ["トカイ", "エゲル", "ヴィッラーニ"]),
        hierarchy("アメリカ", children: [
            "カリフォルニア (ナパ・ヴァレー)", "カリフォルニア (ソノマ)",
            "カリフォルニア (セントラル・コースト / パソ・ロブレス)",
            "カリフォルニア (サンタ・バーバラ)", "オレゴン (ウィラメット・ヴァレー)",
            "ワシントン (コロンビア・ヴァレー)", "ニューヨーク (フィンガー・レイクス)"
        ]),
        hierarchy("カナダ", children: [
            "オンタリオ (ナイアガラ・ペニンシュラ)",
            "ブリティッシュ・コロンビア (オカナガン・ヴァレー)"
        ]),
        hierarchy("チリ", children: [
            "カサブランカ・ヴァレー", "サン・アントニオ・ヴァレー", "アコンカグア・ヴァレー",
            "マイポ・ヴァレー", "カチャポアル・ヴァレー", "コルチャグア・ヴァレー",
            "クリコ・ヴァレー", "マウレ・ヴァレー", "イタタ・ヴァレー"
        ]),
        hierarchy("アルゼンチン", children: [
            "サルタ (カファジャテ)", "サン・フアン", "メンドーサ",
            "パタゴニア (リオ・ネグロ / ネウケン)"
        ]),
        hierarchy("ウルグアイ", children: ["カネロネス", "マルドナド"]),
        hierarchy("オーストラリア", children: [
            "バロッサ・ヴァレー", "イーデン・ヴァレー", "クレア・ヴァレー",
            "マクラーレン・ヴェール", "クナワラ", "ヤラ・ヴァレー",
            "モーニントン・ペニンシュラ", "ハンター・ヴァレー", "マーガレット・リヴァー",
            "タスマニア"
        ]),
        hierarchy("ニュージーランド", children: [
            "ギズボーン", "ホークス・ベイ", "マーティンボロ (ワイララパ)", "マールボロ",
            "ネルソン", "ノース・カンタベリー (ワイパラ)", "セントラル・オタゴ"
        ]),
        hierarchy("南アフリカ", children: [
            "ステレンボッシュ", "パール", "フランシュック", "スワートランド",
            "コンスタンシア", "ウォーカー・ベイ", "エルギン"
        ]),
        hierarchy("日本", children: [
            "北海道", "岩手県", "山形県", "新潟県", "山梨県", "長野県", "兵庫県", "宮崎県"
        ]),
        hierarchy("ギリシャ", children: ["サントリーニ", "ネメア", "ナウサ", "マンティニア"]),
        hierarchy("ジョージア", children: ["カヘティ", "カルトリ", "イメレティ"]),
        hierarchy("レバノン", children: ["ベッカー高原"]),
        hierarchy("イギリス", children: ["サセックス", "ケント", "ハンプシャー"])
    ]

    // MARK: Sake Regions

    private static let sakeRegions: [RegionHierarchy] = [
        hierarchy("北海道", children: ["道央 (札幌・小樽)", "道北 (旭川・上川)", "道東 (釧路・根室)"]),
        hierarchy("青森県", children: ["津軽 (弘前・黒石)", "南部 (八戸・十和田)"]),
        hierarchy("岩手県", children: ["盛岡・紫波 (南部杜氏)", "県南 (花巻・一関)"]),
        hierarchy("宮城県", children: ["県北 (大崎・栗原)", "仙台・塩竈"]),
        hierarchy("秋田県", children: ["中央 (秋田)", "県南 (横手・湯沢)", "県北 (能代)"]),
        hierarchy("山形県", children: ["村山 (山形)", "庄内 (酒田・鶴岡)", "置賜 (米沢)", "最上 (新庄)"]),
        hierarchy("福島県", children: ["会津", "中通り", "浜通り"]),
        hierarchy("茨城県", children: ["県北 (常陸太田・日立)", "県西 (結城・筑西)"]),
        hierarchy("栃木県", children: ["県北 (大田原・那須)", "県南 (小山・栃木)"]),
        hierarchy("群馬県", children: ["北毛 (沼田・川場)", "西毛 (高崎・藤岡)"]),
        hierarchy("埼玉県", children: ["県北 (熊谷・行田)", "秩父"]),
        hierarchy("千葉県", children: ["北総 (佐原・成田)", "上総・房総"]),
        hierarchy("東京都", children: ["多摩 (福生・あきる野・青梅)", "23区"]),
        hierarchy("神奈川県", children: ["県西 (足柄・小田原)", "県央 (海老名・厚木)"]),
        hierarchy("新潟県", children: ["中越 (長岡・魚沼)", "下越 (新潟・村上)", "上越 (上越)", "佐渡"]),
        hierarchy("富山県", children: ["呉東 (富山・黒部)", "呉西 (高岡・砺波)"]),
        hierarchy("石川県", children: ["加賀・白山", "能登"]),
        hierarchy("福井県", children: ["嶺北 (永平寺・大野)", "嶺南 (小浜・敦賀)"]),
        hierarchy("山梨県", children: ["峡北 (北杜・韮崎)", "国中 (甲府・大月)"]),
        hierarchy("長野県", children: ["北信", "中信", "南信", "東信 (佐久・上田)"]),
        hierarchy("岐阜県", children: ["飛騨 (高山・古川)", "美濃 (大垣・多治見)"]),
        hierarchy("静岡県", children: ["中部 (静岡・藤枝・島田)", "東部 (沼津・富士)", "西部 (浜松・掛川)"]),
        hierarchy("愛知県", children: ["知多 (半田・常滑)", "三河 (岡崎・設楽)"]),
        hierarchy("三重県", children: ["伊賀", "北勢 (四日市・鈴鹿)"]),
        hierarchy("滋賀県", children: ["湖南 (甲賀・草津)", "湖北・湖東 (長浜・彦根)"]),
        hierarchy("京都府", children: ["伏見", "丹後・丹波"]),
        hierarchy("大阪府", children: ["北摂 (池田・高槻)", "河内 (交野・富田林)"]),
        hierarchy("兵庫県", children: ["灘五郷", "播州 (西脇・加東・姫路)", "丹波・但馬"]),
        hierarchy("奈良県", children: ["奈良・天理", "宇陀・吉野"]),
        hierarchy("和歌山県", children: ["紀北 (海南・かつらぎ)", "紀南 (田辺・新宮)"]),
        hierarchy("鳥取県", children: ["中部 (倉吉)", "東部・西部 (鳥取・米子)"]),
        hierarchy("島根県", children: ["出雲 (出雲・松江)", "石見 (大田・浜田)"]),
        hierarchy("岡山県", children: ["備前 (赤磐・瀬戸内)", "備中 (倉敷・高梁)", "美作 (津山)"]),
        hierarchy("広島県", children: ["西条 (東広島)", "呉・竹原", "備後 (福山・三次)"]),
        hierarchy("山口県", children: ["岩国・周南", "萩・長門"]),
        hierarchy("徳島県", children: ["吉野川流域 (阿波・美馬)"]),
        hierarchy("香川県", children: ["中讃・西讃 (琴平・観音寺)"]),
        hierarchy("愛媛県", children: ["東予 (西条・今治)", "南予 (宇和島・内子)"]),
        hierarchy("高知県", children: ["土佐"]),
        hierarchy("福岡県", children: ["城島 (久留米)", "筑前・筑後"]),
        hierarchy("佐賀県", children: ["鹿島・嬉野", "唐津・小城"]),
        hierarchy("長崎県", children: ["平戸・壱岐", "島原・佐世保"]),
        hierarchy("熊本県", children: ["熊本・菊池", "球磨"]),
        hierarchy("大分県", children: ["日田・玖珠", "国東・宇佐"]),
        hierarchy("宮崎県", children: ["高千穂・延岡"]),
        hierarchy("鹿児島県", children: ["奄美・薩摩"]),
        hierarchy("沖縄県", children: ["本島 (うるま)"])
    ]

    // MARK: Beer Regions

    private static let beerRegions: [RegionHierarchy] = [
        hierarchy("ドイツ", children: [
            "バイエルン (ミュンヘン)", "フランケン (バンベルク)",
            "ノルトライン (ケルン・デュッセルドルフ)", "ドルトムント", "ベルリン"
        ]),
        hierarchy("ベルギー", children: [
            "フランダース", "ワロン", "ブリュッセル", "パヨッテンラント (ランビック)"
        ]),
        hierarchy("イギリス", children: [
            "イングランド (ロンドン・マンチェスター)", "スコットランド (エジンバラ・アバディーン)",
            "バートン・オン・トレント"
        ]),
        hierarchy("アメリカ", children: [
            "西海岸 (ポートランド・サンディエゴ)", "ニューイングランド (バーモント・マサチューセッツ)",
            "中西部 (シカゴ・ミシガン)", "コロラド (デンバー)"
        ]),
        hierarchy("チェコ", children: ["プルゼニ (ピルゼン)", "プラハ", "モラヴィア"]),
        hierarchy("日本", children: [
            "北海道", "岩手県", "埼玉県", "東京都", "神奈川県", "長野県",
            "静岡県", "三重県", "京都府", "大阪府", "鳥取県", "沖縄県"
        ]),
        hierarchy("デンマーク", children: ["コペンハーゲン"]),
        hierarchy("オランダ", children: ["アムステルダム", "アイントホーフェン"]),
        hierarchy("カナダ", children: [
            "ブリティッシュコロンビア (バンクーバー)", "ケベック (モントリオール)",
            "オンタリオ (トロント)"
        ]),
        hierarchy("アイルランド", children: ["ダブリン", "コーク"]),
        hierarchy("オーストラリア", children: ["ヴィクトリア (メルボルン)", "ニューサウスウェールズ (シドニー)"]),
        hierarchy("ニュージーランド", children: ["ウェリントン", "ネルソン"]),
        hierarchy("ノルウェー", children: ["オスロ", "スタヴァンゲル"]),
        hierarchy("スウェーデン", children: ["ストックホルム", "ヨーテボリ"]),
        hierarchy("エストニア", children: ["タリン"]),
        hierarchy("イタリア", children: ["ピエモンテ", "ロンバルディア"]),
        hierarchy("スペイン", children: ["バルセロナ", "バスク"])
    ]
}

// MARK: - Collection Matrix Model & Data Source

/// 図鑑のペアリング項目（縦軸の産地 × 横軸の品種・米・スタイル）
public struct CollectionItemDefinition: Identifiable, Hashable {
    public let id: UUID
    public let region: String
    public let targetElement: String
    public let category: BeverageCategory
    public let isProOnly: Bool
    public let suggestionHint: String

    public init(
        id: UUID = UUID(),
        region: String,
        targetElement: String,
        category: BeverageCategory,
        isProOnly: Bool = false,
        suggestionHint: String = ""
    ) {
        self.id = id
        self.region = region
        self.targetElement = targetElement
        self.category = category
        self.isProOnly = isProOnly
        self.suggestionHint = suggestionHint.isEmpty
            ? String(
                format: String(localized: "%@産の「%@」系のお酒を記録してみましょう。"),
                region,
                targetElement
            )
            : suggestionHint
    }
}

/// コンプリート図鑑のマスターマッピング管理
public enum CollectionMatrixDataSource {
    static func item(
        _ region: LocalizedStringResource,
        _ targetElement: LocalizedStringResource,
        category: BeverageCategory,
        isProOnly: Bool = false,
        hint: LocalizedStringResource? = nil
    ) -> CollectionItemDefinition {
        CollectionItemDefinition(
            region: String(localized: region),
            targetElement: String(localized: targetElement),
            category: category,
            isProOnly: isProOnly,
            suggestionHint: hint.map { String(localized: $0) } ?? ""
        )
    }

    /// 指定した酒種の有効な掛け合わせリスト
    public static func definitions(for category: BeverageCategory) -> [CollectionItemDefinition] {
        switch category {
        case .wine: wineDefinitions
        case .sake: sakeDefinitions
        case .beer: beerDefinitions
        }
    }

    // MARK: Wine Definitions

    static var wineDefinitions: [CollectionItemDefinition] {
        [
            item("フランス", "カベルネ・ソーヴィニヨン", category: .wine, hint: "シャトー・ラトゥール、シャトー・ムートン・ロートシルト など"),
            item("フランス", "メルロ", category: .wine, hint: "シャトー・ペトリュス、シャトー・シュヴァル・ブラン など"),
            item("フランス", "ピノ・ノワール", category: .wine, hint: "ドメーヌ・ド・ラ・ロマネ・コンティ (DRC)、シャンボール・ミュジニー など"),
            item("フランス", "シャルドネ", category: .wine, hint: "モンラッシェ、シャブリ (ルイ・ジャドなど)"),
            item("フランス", "ソーヴィニヨン・ブラン", category: .wine, hint: "サンセール (アンリ・ブルジョワなど)、プイィ・フュメ"),
            item("フランス", "シラー / シラーズ", category: .wine, hint: "コート・ロティ (E.ギガルなど)、エルミタージュ"),
            item("フランス", "ガメイ", category: .wine, hint: "ボジョレー・ヌーヴォー、フルーリー"),
            item("フランス", "リースリング", category: .wine, isProOnly: true, hint: "アルザス・リースリング (トリンバック、H.ヒューゲル)"),
            item("フランス", "カベルネ・フラン", category: .wine, isProOnly: true, hint: "シノン (シャルル・ジャルグ)、ブルグイユ"),
            item("フランス", "プティ・ヴェルド", category: .wine, isProOnly: true, hint: "ボルドー格付けシャトーのブレンド、または単一品種ワイン"),
            item("フランス", "マルベック", category: .wine, isProOnly: true, hint: "カオール (シャトー・デュ・コトなど)"),
            item("フランス", "ガルナッチャ / グレナッシュ", category: .wine, isProOnly: true, hint: "シャトーヌフ・デュ・パプ (シャトー・ド・ボーカステル)"),
            item("フランス", "ムールヴェードル", category: .wine, isProOnly: true, hint: "バンドール (ドメーヌ・テンピエ)"),
            item("フランス", "カリニャン", category: .wine, isProOnly: true, hint: "ラングドック・ルーションのV.I.P.V. や古木キュヴェ"),
            item("フランス", "サンソー", category: .wine, isProOnly: true, hint: "南仏のロゼワインやローヌのブレンド用品種"),
            item("フランス", "タナ", category: .wine, isProOnly: true, hint: "マディラン (シャトー・モンテュス)"),
            item("フランス", "シュナン・ブラン", category: .wine, isProOnly: true, hint: "ヴォーヴレ (ドメーヌ・ド・ユエ)、サトゥルニエ"),
            item("フランス", "セミヨン", category: .wine, isProOnly: true, hint: "ソーテルヌ (シャトー・ディケム)"),
            item("フランス", "ヴィオニエ", category: .wine, isProOnly: true, hint: "コンドリュー (E.ギガル「ラ・ドリアーヌ」)"),
            item("フランス", "ピノ・グリ / ピノ・グリージョ", category: .wine, isProOnly: true, hint: "アルザス・ピノ・グリ (マルセル・ダイスなど)"),
            item("フランス", "ゲヴュルツトラミネール", category: .wine, isProOnly: true, hint: "アルザス・ゲヴュルツトラミネール (トリンバック)"),
            item("フランス", "ミュスカデ", category: .wine, isProOnly: true, hint: "ミュスカデ・セーヴル・エ・メーヌ (シュール・リー)"),
            item("フランス", "マルサンヌ", category: .wine, isProOnly: true, hint: "サン・ペーレ、エルミタージュ・ブラン"),
            item("フランス", "ルーサンヌ", category: .wine, isProOnly: true, hint: "コート・デュ・ローヌ・ブランの高級キュヴェ"),
            item("フランス", "グルナッシュ・ブラン", category: .wine, isProOnly: true, hint: "コート・デュ・ローヌやルーションの白ワイン"),
            item("フランス", "シャスラ", category: .wine, isProOnly: true, hint: "サヴォワ地方の白ワイン (リポレなど)"),
            item("フランス", "ピノ・ブラン", category: .wine, isProOnly: true, hint: "アルザス・ピノ・ブラン"),
            item("フランス", "サヴァニャン", category: .wine, isProOnly: true, hint: "ジュラ地方のヴァン・ジョーヌ (黄ワイン)"),
            item("フランス", "ユニ・ブラン", category: .wine, isProOnly: true, hint: "コニャックやアルマニャックの原料、コスティエ・ド・ニーム等"),
            item("イタリア", "サンジョヴェーゼ", category: .wine, hint: "キャンティ・クラシコ (アンティノリなど)、ブルネッロ・ディ・モンタルチーノ"),
            item("イタリア", "ネッビオーロ", category: .wine, hint: "バローロ (ガヤ、ジャコモ・コンテルノ)、バルバレスコ"),
            item("イタリア", "バルベラ", category: .wine, hint: "バルベラ・ダスティ (ボッジョーロなど)"),
            item("イタリア", "ピノ・グリ / ピノ・グリージョ", category: .wine, hint: "フリウリやヴェネトのピノ・グリージョ (サン・マルゲリータ)"),
            item("イタリア", "グレーラ", category: .wine, hint: "プロセッコ (ビソル、カ・ディ・レオーネ)"),
            item("イタリア", "ドルチェット", category: .wine, isProOnly: true, hint: "ドルチェット・ディ・ディアーノ・ダルバ"),
            item("イタリア", "モンテプルチアーノ", category: .wine, isProOnly: true, hint: "モンテプルチアーノ・ダブルッツォ (カタルディ・マドンナ)"),
            item("イタリア", "アリアニコ", category: .wine, isProOnly: true, hint: "タウラス (マストロヤーニ)"),
            item("イタリア", "ネグロアマーロ", category: .wine, isProOnly: true, hint: "サリーチェ・サレンティーノ"),
            item("イタリア", "プリミティーヴォ / ジンファンデル", category: .wine, isProOnly: true, hint: "プリミティーヴォ・ディ・マンデュリア"),
            item("イタリア", "コルヴィーナ", category: .wine, isProOnly: true, hint: "アマローネ・ディ・ヴァルポリチェッラ (マァジ、アッレ格)"),
            item("イタリア", "ネロ・ダーヴォラ", category: .wine, isProOnly: true, hint: "シチリアの赤ワイン (プラネタなど)"),
            item("イタリア", "ネレッロ・マスカレーゼ", category: .wine, isProOnly: true, hint: "エトナ・ロッソ (テッレ・ネーレ)"),
            item("イタリア", "フラッパート", category: .wine, isProOnly: true, hint: "チェラスオーロ・ディ・ヴィットリア"),
            item("イタリア", "サグランティーノ", category: .wine, isProOnly: true, hint: "サグランティーノ・ディ・モンテファルコ (アルナルド・カプリライ)"),
            item("イタリア", "ランブルスコ", category: .wine, isProOnly: true, hint: "ランブルスコ・ディ・セドレート (キアラリ)"),
            item("イタリア", "シャルドネ", category: .wine, isProOnly: true, hint: "ガヴィア (ガヤ「バティアール」)"),
            item("イタリア", "トレッビアーノ", category: .wine, isProOnly: true, hint: "トレッビアーノ・ダブルッツォ (エメディオ・ペペ)"),
            item("イタリア", "ヴェルメンティーノ", category: .wine, isProOnly: true, hint: "ヴェルメンティーノ・ディ・サルデーニャ (カピキーラ)"),
            item("イタリア", "コルテーゼ", category: .wine, isProOnly: true, hint: "ガヴィ (ラ・スコラーカ)"),
            item("イタリア", "ガルガーネガ", category: .wine, isProOnly: true, hint: "ソアヴェ・クラッシコ (ピエロパン、インカマッティ)"),
            item("イタリア", "ヴェルディッキオ", category: .wine, isProOnly: true, hint: "ヴェルディッキオ・デイ・カステッリ・ディ・イエージ (ブッチ)"),
            item("イタリア", "ペコリーノ", category: .wine, isProOnly: true, hint: "アブルッツォやマルケのペコリーノ種白ワイン"),
            item("イタリア", "パッセリーナ", category: .wine, isProOnly: true, hint: "中部イタリアの土着品種白ワイン"),
            item("イタリア", "フィアーノ", category: .wine, isProOnly: true, hint: "フィアーノ・ディ・アヴェッリーノ (マストロベラルディーノ)"),
            item("イタリア", "グレーコ", category: .wine, isProOnly: true, hint: "グレーコ・ディ・トッフォ"),
            item("イタリア", "フリウラーノ", category: .wine, isProOnly: true, hint: "フリウリのコッリオ白ワイン (ヴィエ・ディ・ロマンス)"),
            item("スペイン", "テンプラニーリョ", category: .wine, hint: "リオハ・グラン・レセルバ (マルケス・デ・リスカル、ベガ・シシリア)"),
            item("スペイン", "ガルナッチャ / グレナッシュ", category: .wine, hint: "プリラート (アルバロ・パラシオ「レルミタ」)"),
            item("スペイン", "アルバリーニョ", category: .wine, hint: "リアス・バイシャス (マルデ・アモ、マルトックス)"),
            item("スペイン", "モナストレル", category: .wine, isProOnly: true, hint: "フミージャの赤ワイン (カストロ・デス・ヒネス)"),
            item("スペイン", "カリニャン", category: .wine, isProOnly: true, hint: "カタルーニャのカリニェナ (サムソ)"),
            item("スペイン", "メンシア", category: .wine, isProOnly: true, hint: "ビエルソの赤ワイン (パラシオ・デ・フェラドス)"),
            item("スペイン", "ヴェルデホ", category: .wine, isProOnly: true, hint: "ルエダの白ワイン (マルケス・デ・リスカル)"),
            item("スペイン", "ゴデーリョ", category: .wine, isProOnly: true, hint: "バルデオーラスの高級白ワイン (ラファエル・パラシオ)"),
            item("スペイン", "マカベオ", category: .wine, isProOnly: true, hint: "カバ (スパークリングワイン) の主要ブレンド品種"),
            item("スペイン", "チャレッロ", category: .wine, isProOnly: true, hint: "レコレタのカバ、またはペネデスのスティル白ワイン"),
            item("スペイン", "パレリャーダ", category: .wine, isProOnly: true, hint: "フランソワやカバの気品あるブレンド白"),
            item("スペイン", "パロミノ", category: .wine, isProOnly: true, hint: "シェリー酒 (フィノやマンサニージャの原料)"),
            item("ポルトガル", "トウリガ・ナショナル", category: .wine, isProOnly: true, hint: "ポルトワイン、ドウロの赤ワイン (クインタ・ド・ヴァルード)"),
            item("ポルトガル", "トウリガ・フランカ", category: .wine, isProOnly: true, hint: "ドウロの赤ワインおよびポート酒ブレンド"),
            item("ポルトガル", "ティンタ・ロリス", category: .wine, isProOnly: true, hint: "アラゴン風テンプラニーリョのフルボディ赤"),
            item("ポルトガル", "バガ", category: .wine, isProOnly: true, hint: "バラダの長期熟成赤ワイン (ルイス・ペレイラ)"),
            item("ポルトガル", "アルバリーニョ", category: .wine, isProOnly: true, hint: "ヴィーニョ・ヴェルデの高品質アルバリーニョ (ソアレイロ)"),
            item("ポルトガル", "ロウレイロ", category: .wine, isProOnly: true, hint: "アロマティックなヴィーニョ・ヴェルデ白"),
            item("ポルトガル", "アリント", category: .wine, isProOnly: true, hint: "ブブレスやテージョのミネラル豊かな白ワイン"),
            item("ポルトガル", "フェルナン・ピレス", category: .wine, isProOnly: true, hint: "フェト・ダ・グラサなどの華やかな白ワイン"),
            item("ドイツ", "リースリング", category: .wine, hint: "ラインガウ / モーゼル・リースリング (エゴン・ミュラー、J.J.プリュム)"),
            item("ドイツ", "シュペートブルグンダー (ピノ・ノワール)", category: .wine, hint: "バーデンやファルツのシュペートブルグンダー (ベルンハルト・フーバー)"),
            item("ドイツ", "ヴァイスブルグンダー (ピノ・ブラン)", category: .wine, isProOnly: true, hint: "ピーロートや各地の高品質ピノ・ブラン"),
            item("ドイツ", "グラウブルグンダー (ピノ・グリ)", category: .wine, isProOnly: true, hint: "バーデンのリッチなグラウブルグンダー"),
            item("ドイツ", "シルヴァーナー", category: .wine, isProOnly: true, hint: "フランケン地方のワイン (フランケン・ボトル)"),
            item("ドイツ", "ミュラー・トゥルガウ", category: .wine, isProOnly: true, hint: "フランケンやバーデンの日常向きフルーティー白"),
            item("ドイツ", "ドルンフェルダー", category: .wine, isProOnly: true, hint: "濃い色合いを持つドイツのフルーティーな赤"),
            item("オーストリア", "グリューナー・フェルトリーナー", category: .wine, isProOnly: true, hint: "ヴァッハウのグリューナー・フェルトリーナー (ニコライホーフ)"),
            item("オーストリア", "ブラウフランキッシュ", category: .wine, isProOnly: true, hint: "ブルゲンランドの赤ワイン (モーザーなど)"),
            item("オーストリア", "ツヴァイゲルト", category: .wine, isProOnly: true, hint: "オーストリアで最も栽培される赤ワイン品種"),
            item("オーストリア", "サン・ローラン", category: .wine, isProOnly: true, hint: "ピノ・ノワールに似たスパイシーな赤ワイン"),
            item("スイス", "シャスラ", category: .wine, isProOnly: true, hint: "ヴォー州、ローザンヌやAIGLEのシャスラ"),
            item("スイス", "ピノ・ノワール", category: .wine, isProOnly: true, hint: "グラウビュンデン州の高級ピノ・ノワール (ガッタリ)"),
            item("ハンガリー", "フルミント", category: .wine, isProOnly: true, hint: "トカイ・アスー (貴腐ワイン、オレムスなど)"),
            item("ハンガリー", "ハールシュレヴェリュー", category: .wine, isProOnly: true, hint: "トカイの伝統的な貴腐ブレンド用白品種"),
            item("アメリカ", "カベルネ・ソーヴィニヨン", category: .wine, hint: "ナパ・ヴァレー (スタッグス・リープ、ケイマス、スクリーミング・イーグル)"),
            item("アメリカ", "シャルドネ", category: .wine, hint: "カリフォルニア (キスラー、オーベール、ロシアン・リヴァー・ヴァレー)"),
            item("アメリカ", "ピノ・ノワール", category: .wine, hint: "オレゴン / ソノマ (ウィラメット・ヴァレー、コスタ・ブラウン)"),
            item("アメリカ", "プリミティーヴォ / ジンファンデル", category: .wine, hint: "ソノマやナパの古木ジンファンデル (リッジ・ヴィンヤーズ)"),
            item("アルゼンチン", "マルベック", category: .wine, hint: "メンドーサのマルベック (カテナ・サパータ)"),
            item("チリ", "カルメネール", category: .wine, hint: "コルチャグア・ヴァレー (モンテス・パープル・エンジェル)"),
            item("チリ", "ソーヴィニヨン・ブラン", category: .wine, hint: "レイダやカサブランカ・ヴァレーの爽快な白 (エラスリス)"),
            item("アメリカ", "メルロ", category: .wine, isProOnly: true, hint: "ナパのメルロ (ダックホーン)"),
            item("アメリカ", "シラー / シラーズ", category: .wine, isProOnly: true, hint: "シーカーやシラーによるカリフォルニアのパワフルな赤"),
            item("アメリカ", "ソーヴィニヨン・ブラン", category: .wine, isProOnly: true, hint: "ナパの樽熟成ソーヴィニヨン・ブラン (モンダヴィ)"),
            item("チリ", "カベルネ・ソーヴィニヨン", category: .wine, isProOnly: true, hint: "アルマヴィヴァ、ドン・メルチョー"),
            item("チリ", "パイス", category: .wine, isProOnly: true, hint: "チリ最古のブドウ樹から造られるビオワイン (トーレスなど)"),
            item("アルゼンチン", "トロンテス", category: .wine, isProOnly: true, hint: "サルタ州カフェジャテの華やかな白ワイン (コレス・デ・カファジャテ)"),
            item("アルゼンチン", "ボナルダ", category: .wine, isProOnly: true, hint: "メンドーサのジューシーな赤ワイン"),
            item("カナダ", "リースリング", category: .wine, isProOnly: true, hint: "ナイアガラ半島のドライ〜アイスワイン (ストロ・アイランド)"),
            item("カナダ", "ヴィダル", category: .wine, isProOnly: true, hint: "オンタリオ州のアイスワイン (ピーター・リーマン等)"),
            item("ウルグアイ", "タナ", category: .wine, isProOnly: true, hint: "ウルグアイの国酒的タナ (ボデガ・ガルソン)"),
            item("オーストラリア", "シラー / シラーズ", category: .wine, hint: "バロッサ・ヴァレー (ペンフォールズ「グランジ」、トルブレック)"),
            item("オーストラリア", "シャルドネ", category: .wine, hint: "ヤラ・ヴァレー / アデレード・ヒルズ (ギガ・バワーズ、ペンフォールズ)"),
            item("ニュージーランド", "ソーヴィニヨン・ブラン", category: .wine, hint: "マールボロ (クラウディ・ベイ、オイスター・ベイ)"),
            item("ニュージーランド", "ピノ・ノワール", category: .wine, hint: "セントラル・オタゴ (フェルトン・ロード、アプロ・ロード)"),
            item("オーストラリア", "カベルネ・ソーヴィニヨン", category: .wine, isProOnly: true, hint: "クーンワラ (ルーウィン・エステート、ペンフォールズ「707」)"),
            item("オーストラリア", "セミヨン", category: .wine, isProOnly: true, hint: "ハンター・ヴァレーの長期熟成セミヨン (ティレルズ)"),
            item("オーストラリア", "リースリング", category: .wine, isProOnly: true, hint: "クレア・ヴァレーやイーデン・ヴァレーの辛口リースリング (ピーター・レーマン)"),
            item("ニュージーランド", "シャルドネ", category: .wine, isProOnly: true, hint: "ホークス・ベイやマールボロの上質シャルドネ (テ・マタ)"),
            item("南アフリカ", "シュナン・ブラン", category: .wine, isProOnly: true, hint: "スワートランド / ステレンボッシュ (バッド・ボーイ、サディ・ファミリー)"),
            item("南アフリカ", "ピノタージュ", category: .wine, isProOnly: true, hint: "カノンコップなどの固有品種赤ワイン"),
            item("南アフリカ", "シラー / シラーズ", category: .wine, isProOnly: true, hint: "シラーによるスパイシーで美しい赤 (ブーケンハーツーフロート)"),
            item("南アフリカ", "カベルネ・ソーヴィニヨン", category: .wine, isProOnly: true, hint: "ステレンボッシュのボルドーブレンド (ルイ・ルートル)"),
            item("日本", "甲州", category: .wine, hint: "勝沼醸造「アルガブランカ」、中央葡萄酒「グレイス甲州」"),
            item("日本", "マスカット・ベーリーA", category: .wine, hint: "マルエス、シャトー勝沼、シャトー・メルシャン「穂坂」"),
            item("日本", "メルロ", category: .wine, isProOnly: true, hint: "シャトー・メルシャン「桔梗ヶ原メルロ」、ドメーヌ・ミエ・イケノ"),
            item("日本", "シャルドネ", category: .wine, isProOnly: true, hint: "ココ・ファーム・ワイナリー、タケダワイナリー"),
            item("日本", "ケルナー", category: .wine, isProOnly: true, hint: "北海道余市・千歳ワイナリー、北海道ワイン (おたる特選)"),
            item("日本", "ツヴァイゲルト", category: .wine, isProOnly: true, hint: "北海道の冷涼な気候で育つ力強い赤 (宝水ワイナリー)"),
            item("日本", "ピノ・ノワール", category: .wine, isProOnly: true, hint: "ドメーヌ・タカヒコ (ヨイチ・ノボリ「ナナサイ」)"),
            item("日本", "ソーヴィニヨン・ブラン", category: .wine, isProOnly: true, hint: "各地の新進ワイナリーによるハーブ香豊かな白"),
            item("日本", "カベルネ・ソーヴィニヨン", category: .wine, isProOnly: true, hint: "長野や山梨の本格的ボルドー系赤ワイン"),
            item("日本", "山葡萄", category: .wine, isProOnly: true, hint: "岩手・山形のヤマ・ブドウ交配種の野性味あるワイン"),
            item("日本", "ナイアガラ", category: .wine, isProOnly: true, hint: "甘く芳醇な香りの日本固有(アメリカ系)白ワイン"),
            item("ギリシャ", "アシルティコ", category: .wine, isProOnly: true, hint: "サントリーニ島のミネラル爆弾的白ワイン (ガイア)"),
            item("ギリシャ", "クシノマヴロ", category: .wine, isProOnly: true, hint: "ナウサの長熟な赤ワイン (タイナロス)"),
            item("ギリシャ", "アギオルギティコ", category: .wine, isProOnly: true, hint: "ネメアのフルーティーな赤ワイン (スクーラス)"),
            item("ジョージア", "ルカツィテリ", category: .wine, isProOnly: true, hint: "クヴェヴリ (土壺) で醸す伝統的オレンジワイン"),
            item("ジョージア", "サペラヴィ", category: .wine, isProOnly: true, hint: "果肉まで赤い、ジョージアの代表的黒ブドウ品種"),
            item("レバノン", "サンソー", category: .wine, isProOnly: true, hint: "ベカ・バレーの歴史的ワイナリー (シャトー・ミュージアム)"),
            item("イギリス", "シャルドネ", category: .wine, isProOnly: true, hint: "ナイティンバーなどのスパークリング用シャルドネ"),
            item("イギリス", "ピノ・ノワール", category: .wine, isProOnly: true, hint: "ハンプシャーやサセックスのスパークリング・赤ワイン")
        ]
    }

    // MARK: Sake Definitions

    private static let sakeDefinitions: [CollectionItemDefinition] = [
        item("北海道", "彗星", category: .sake, hint: "国稀、北の誉、男山 の彗星仕込み"),
        item("北海道", "吟風", category: .sake, isProOnly: true, hint: "千歳鶴、国士無双 の吟風純米"),
        item("北海道", "きたしずく", category: .sake, isProOnly: true, hint: "上川大雪、二世古 のきたしずく"),
        item("青森県", "華吹雪", category: .sake, hint: "陸奥八仙、田酒 の華吹雪仕込み"),
        item("青森県", "華想い", category: .sake, isProOnly: true, hint: "田酒 純米大吟醸 華想い"),
        item("青森県", "豊盃", category: .sake, isProOnly: true, hint: "豊盃 (三浦酒造の看板銘柄)"),
        item("青森県", "吟烏帽子", category: .sake, isProOnly: true, hint: "青森県の新しい酒米を用いた地酒"),
        item("青森県", "古城錦", category: .sake, isProOnly: true, hint: "幻の酒米「古城錦」を使った青森の限定酒"),
        item("岩手県", "吟ぎんが", category: .sake, hint: "赤武 (AKABU)、南部美人 の吟ぎんが"),
        item("岩手県", "ぎんおとめ", category: .sake, isProOnly: true, hint: "浜千鳥、あさ開 のぎんおとめ"),
        item("岩手県", "結の香", category: .sake, isProOnly: true, hint: "銘酒 鷲の尾、南部美人 の最高峰純米大吟醸"),
        item("岩手県", "美山錦", category: .sake, isProOnly: true, hint: "廣喜、月の輪 の美山錦"),
        item("宮城県", "蔵の華", category: .sake, hint: "伯楽星 (新澤醸造店)、宮寒梅 の蔵の華"),
        item("宮城県", "吟のいろは", category: .sake, isProOnly: true, hint: "宮城県が開発した新しい酒米「吟のいろは」の純米大吟醸"),
        item("宮城県", "美山錦", category: .sake, isProOnly: true, hint: "墨廼江、黄金澤 の美山錦"),
        item("宮城県", "山田錦", category: .sake, isProOnly: true, hint: "浦霞、日高見 の山田錦"),
        item("宮城県", "ササニシキ", category: .sake, isProOnly: true, hint: "黄金澤 山廃純米 (食用米ササニシキ使用)"),
        item("秋田県", "秋田酒こまち", category: .sake, hint: "新政 (No.6等)、一白水成 の秋田酒こまち"),
        item("秋田県", "美山錦", category: .sake, isProOnly: true, hint: "飛良泉、春霞 の美山錦"),
        item("秋田県", "美郷錦", category: .sake, isProOnly: true, hint: "春霞、山本 の美郷錦"),
        item("秋田県", "百田", category: .sake, isProOnly: true, hint: "新政の「Colors」シリーズ (木邨酒造などでも使用)"),
        item("秋田県", "改良信交", category: .sake, isProOnly: true, hint: "阿櫻、ゆきの美人 の改良信交"),
        item("秋田県", "一穂積", category: .sake, isProOnly: true, hint: "秋田県の次世代酒米「一穂積」を使った純米酒"),
        item("秋田県", "星あかり", category: .sake, isProOnly: true, hint: "秋田県の可憐な酒米「星あかり」のお酒"),
        item("秋田県", "山田錦", category: .sake, isProOnly: true, hint: "天の戸、太平山 の山田錦仕込み"),
        item("山形県", "出羽燦々", category: .sake, hint: "出羽桜、東光 の出羽燦々"),
        item("山形県", "出羽の里", category: .sake, isProOnly: true, hint: "栄光冨士、錦之江 の出羽の里"),
        item("山形県", "美山錦", category: .sake, isProOnly: true, hint: "くどき上手、上喜元 の美山錦"),
        item("山形県", "雪女神", category: .sake, isProOnly: true, hint: "山形県が誇る大吟醸向けの最高峰酒米「雪女神」"),
        item("山形県", "酒未来", category: .sake, isProOnly: true, hint: "十四代 (高木酒造) 開発の希少な酒米「酒未来」"),
        item("山形県", "山酒4号", category: .sake, isProOnly: true, hint: "別名「羽州誉」。十四代や東光などで使用"),
        item("山形県", "改良信交", category: .sake, isProOnly: true, hint: "山形の伝統的酒米を用いた味わい深い純米酒"),
        item("山形県", "羽州誉", category: .sake, isProOnly: true, hint: "芳醇でキレのある山形のプレミアム酒"),
        item("山形県", "龍の落とし子", category: .sake, isProOnly: true, hint: "十四代蔵元の独自開発米「龍の落とし子」"),
        item("山形県", "亀粋", category: .sake, isProOnly: true, hint: "楯野川 などの亀粋仕込み"),
        item("山形県", "豊国", category: .sake, isProOnly: true, hint: "山形の地酒蔵が醸す豊国仕込みの酒"),
        item("山形県", "愛山", category: .sake, isProOnly: true, hint: "栄光冨士、東光などの愛山純米大吟醸"),
        item("福島県", "夢の香", category: .sake, hint: "飛露喜、写楽 の夢の香仕込み"),
        item("福島県", "五百万石", category: .sake, isProOnly: true, hint: "廣戸川、奥の松 の五百万石"),
        item("福島県", "福乃香", category: .sake, isProOnly: true, hint: "福島県の新しいエース酒米「福乃香」"),
        item("福島県", "山田錦", category: .sake, isProOnly: true, hint: "飛露喜、自然郷 の山田錦"),
        item("福島県", "美山錦", category: .sake, isProOnly: true, hint: "会津中将、国権 の美山錦"),
        item("茨城県", "ひたち錦", category: .sake, hint: "来福、浦里 のひたち錦"),
        item("茨城県", "五百万石", category: .sake, isProOnly: true, hint: "一品、武勇 の五百万石"),
        item("茨城県", "美山錦", category: .sake, isProOnly: true, hint: "郷乃誉 (花薫光) の美山錦"),
        item("茨城県", "渡船", category: .sake, isProOnly: true, hint: "来福 (副シグネチャーの幻の酒米・渡船)"),
        item("茨城県", "山田錦", category: .sake, isProOnly: true, hint: "来福 超辛口山田錦"),
        item("栃木県", "山田錦", category: .sake, hint: "鳳凰美田 (小林酒造)、仙禽 の山田錦"),
        item("栃木県", "五百万石", category: .sake, isProOnly: true, hint: "燦爛、東力士 の五百万石"),
        item("栃木県", "夢ささら", category: .sake, isProOnly: true, hint: "鳳凰美田、若駒 の夢ささら"),
        item("栃木県", "ひとごこち", category: .sake, isProOnly: true, hint: "惣誉、四季桜 のひとごこち"),
        item("栃木県", "とちぎ酒14", category: .sake, isProOnly: true, hint: "栃木県オリジナル酵母と酒米による県産酒"),
        item("群馬県", "五百万石", category: .sake, hint: "聖 (土田酒造)、流輝 の五百万石"),
        item("群馬県", "若水", category: .sake, isProOnly: true, hint: "尾瀬の雪どけ、群馬泉 の若水"),
        item("群馬県", "改良信交", category: .sake, isProOnly: true, hint: "土田、町田酒造 の改良信交"),
        item("群馬県", "舞風", category: .sake, isProOnly: true, hint: "群馬県オリジナル酒米「舞風」の純米吟醸"),
        item("群馬県", "山酒4号", category: .sake, isProOnly: true, hint: "浅間山 の山酒4号仕込み"),
        item("群馬県", "山田錦", category: .sake, isProOnly: true, hint: "聖、貴娘 の山田錦"),
        item("埼玉県", "さけ武蔵", category: .sake, hint: "神亀、秩父錦、晴雲 のさけ武蔵"),
        item("埼玉県", "山田錦", category: .sake, isProOnly: true, hint: "花陽浴 (南陽醸造)、彩來 の山田錦"),
        item("埼玉県", "五百万石", category: .sake, isProOnly: true, hint: "秩父源流水、鏡山 の五百万石"),
        item("千葉県", "五百万石", category: .sake, hint: "寿萬亀、聖泉 の五百万石"),
        item("千葉県", "総の舞", category: .sake, isProOnly: true, hint: "甲子 (飯沼本家)、鳴海 の総の舞"),
        item("千葉県", "山田錦", category: .sake, isProOnly: true, hint: "木戸泉、不動 の山田錦"),
        item("東京都", "一般米（食用米）", category: .sake, hint: "澤乃井 (小澤酒造：多摩の清酒)"),
        item("神奈川県", "山田錦", category: .sake, hint: "いずみ橋 (泉橋酒造)、残草蓬莱 の山田錦"),
        item("神奈川県", "楽風舞", category: .sake, isProOnly: true, hint: "いずみ橋酒造の恵シリーズ (楽風舞)"),
        item("神奈川県", "若水", category: .sake, isProOnly: true, hint: "神奈川の隠れた名酒の若水仕込み"),
        item("神奈川県", "雄町", category: .sake, isProOnly: true, hint: "いずみ橋 雄町純米吟醸"),
        item("新潟県", "五百万石", category: .sake, hint: "越乃寒梅、久保田 (千寿・百寿)、八海山"),
        item("新潟県", "越淡麗", category: .sake, isProOnly: true, hint: "久保田 (萬寿)、北雪、真野鶴 の越淡麗"),
        item("新潟県", "山田錦", category: .sake, isProOnly: true, hint: "麒麟山、朝日山 の山田錦大吟醸"),
        item("新潟県", "たかね錦", category: .sake, isProOnly: true, hint: "荷札酒 (加茂錦) 等のたかね錦"),
        item("新潟県", "一本〆", category: .sake, isProOnly: true, hint: "根知男山 (渡辺酒造店) の一本〆"),
        item("新潟県", "菊水", category: .sake, isProOnly: true, hint: "菊水酒造の代表的辛口酒"),
        item("新潟県", "越神楽", category: .sake, isProOnly: true, hint: "新潟県オリジナルの高品質酒米"),
        item("新潟県", "楽風舞", category: .sake, isProOnly: true, hint: "新潟の若手蔵が挑戦する楽風舞のお酒"),
        item("富山県", "五百万石", category: .sake, hint: "勝駒 (清都酒造場)、若鶴 の五百万石"),
        item("富山県", "山田錦", category: .sake, isProOnly: true, hint: "羽根屋 (富美菊酒造) の山田錦"),
        item("富山県", "雄山錦", category: .sake, isProOnly: true, hint: "立山、幼竹 の雄山錦"),
        item("富山県", "富の香", category: .sake, isProOnly: true, hint: "富山県オリジナルの酒米「富の香」"),
        item("富山県", "美山錦", category: .sake, isProOnly: true, hint: "満寿泉 の美山錦"),
        item("石川県", "五百万石", category: .sake, hint: "手取川 (吉田酒造店)、菊姫 の五百万石"),
        item("石川県", "石川門", category: .sake, isProOnly: true, hint: "加賀鳶、獅子の里 の石川門"),
        item("石川県", "石川酒68号", category: .sake, isProOnly: true, hint: "石川県の希少な新酒米を使った地酒"),
        item("石川県", "山田錦", category: .sake, isProOnly: true, hint: "百万石乃白、車多酒造 (天狗舞)"),
        item("福井県", "五百万石", category: .sake, hint: "黒龍 (黒龍酒造)、白龍 の五百万石"),
        item("福井県", "さかほまれ", category: .sake, isProOnly: true, hint: "黒龍酒造と福井県が開発した最高峰酒米「さかほまれ」"),
        item("福井県", "越の雫", category: .sake, isProOnly: true, hint: "常山、一本義 の越の雫"),
        item("福井県", "九頭竜", category: .sake, isProOnly: true, hint: "黒龍酒造の「九頭竜」シリーズ"),
        item("福井県", "神力", category: .sake, isProOnly: true, hint: "早瀬浦 の神力仕込み"),
        item("福井県", "山田錦", category: .sake, isProOnly: true, hint: "黒龍 大吟醸 龍 (山田錦)"),
        item("山梨県", "ひとごこち", category: .sake, hint: "七賢 (山梨銘醸) のひとごこち"),
        item("山梨県", "夢山水", category: .sake, isProOnly: true, hint: "旦 (笹一酒造) の夢山水"),
        item("山梨県", "玉栄", category: .sake, isProOnly: true, hint: "山梨の地酒蔵が醸す玉栄純米"),
        item("山梨県", "山田錦", category: .sake, isProOnly: true, hint: "七賢 純米大吟醸 絹の味"),
        item("山梨県", "美山錦", category: .sake, isProOnly: true, hint: "春うらら等の山梨の美山錦酒"),
        item("長野県", "美山錦", category: .sake, hint: "真澄 (宮坂醸造)、大信州 の美山錦"),
        item("長野県", "ひとごこち", category: .sake, isProOnly: true, hint: "夜明け前 (小野酒造店)、川中島幻舞"),
        item("長野県", "山恵錦", category: .sake, isProOnly: true, hint: "信州の新しいオリジナル酒米「山恵錦」"),
        item("長野県", "金紋錦", category: .sake, isProOnly: true, hint: "依田川、大信州、産土などの金紋錦仕込み"),
        item("長野県", "しらかば錦", category: .sake, isProOnly: true, hint: "長野県の稀少な酒米を用いた限定酒"),
        item("長野県", "たかね錦", category: .sake, isProOnly: true, hint: "豊香、スキー正宗 のたかね錦"),
        item("長野県", "山田錦", category: .sake, isProOnly: true, hint: "澤の花、黒澤 の山田錦"),
        item("岐阜県", "ひだほまれ", category: .sake, hint: "小左衛門、三千盛、百春 のひだほまれ"),
        item("岐阜県", "五百万石", category: .sake, isProOnly: true, hint: "達磨正宗、房島屋 の五百万石"),
        item("静岡県", "山田錦", category: .sake, hint: "磯自慢 (磯自慢酒造) の山田錦特等米"),
        item("静岡県", "令和誉富士", category: .sake, isProOnly: true, hint: "富士高砂、英君 の令和誉富士"),
        item("静岡県", "誉富士", category: .sake, isProOnly: true, hint: "白隠正宗、初亀 の誉富士"),
        item("愛知県", "夢山水", category: .sake, hint: "蓬莱泉 (関谷醸造「空」)、九重美碧"),
        item("愛知県", "若水", category: .sake, isProOnly: true, hint: "長珍、醸し人九平次 (一部スペック) の若水"),
        item("愛知県", "夢吟香", category: .sake, isProOnly: true, hint: "義侠、想天坊 の夢吟香"),
        item("愛知県", "山田錦", category: .sake, isProOnly: true, hint: "醸し人九平次 (萬乗醸造) の山田錦"),
        item("三重県", "山田錦", category: .sake, hint: "作 (清水清三郎商店「ZASSO」)、而今 (木屋正酒造)"),
        item("三重県", "神の穂", category: .sake, isProOnly: true, hint: "半蔵、瀧自慢 の神の穂"),
        item("三重県", "五百万石", category: .sake, isProOnly: true, hint: "而今 五百万石無濾過生"),
        item("三重県", "伊勢錦", category: .sake, isProOnly: true, hint: "鈴鹿川、るみ子の酒の幻の伊勢錦仕込み"),
        item("滋賀県", "山田錦", category: .sake, hint: "松の司 (宇都宮酒造)、笑四季 の山田錦"),
        item("滋賀県", "玉栄", category: .sake, isProOnly: true, hint: "浪乃音、七本槍 の玉栄"),
        item("滋賀県", "吟吹雪", category: .sake, isProOnly: true, hint: "滋賀県が誇る大吟醸用酒米「吟吹雪」"),
        item("滋賀県", "滋賀渡船6号", category: .sake, isProOnly: true, hint: "冨田酒造「七本槍 渡船6号」"),
        item("京都府", "祝", category: .sake, hint: "英勲、玉川、澤屋まつもと の京都産酒米「祝」"),
        item("京都府", "五百万石", category: .sake, isProOnly: true, hint: "蒼空、月桂冠 の五百万石仕込み"),
        item("京都府", "山田錦", category: .sake, isProOnly: true, hint: "招徳、城陽 の山田錦"),
        item("大阪府", "山田錦", category: .sake, hint: "秋鹿 (秋鹿酒造：能勢の自社田山田錦)"),
        item("大阪府", "雄町", category: .sake, isProOnly: true, hint: "秋鹿 雄町純米吟醸"),
        item("兵庫県", "山田錦", category: .sake, hint: "播州山田錦を使用した全国の最高峰銘柄 (獺祭、黒龍など)"),
        item("兵庫県", "愛山", category: .sake, hint: "十四代、飛露喜、花陽浴 などの超プレミアム愛山"),
        item("兵庫県", "五百万石", category: .sake, isProOnly: true, hint: "兵庫県産五百万石を用いたすっきり辛口酒"),
        item("兵庫県", "白鶴錦", category: .sake, isProOnly: true, hint: "白鶴酒造開発の姉妹米 (高木酒造「十四代 白鶴錦」など)"),
        item("兵庫県", "兵庫北錦", category: .sake, isProOnly: true, hint: "播州一献、香住鶴 の兵庫北錦"),
        item("兵庫県", "山田穂", category: .sake, isProOnly: true, hint: "山田錦の母にあたる希少米「山田穂」の純米大吟醸"),
        item("兵庫県", "兵庫錦", category: .sake, isProOnly: true, hint: "兵庫県が育成した新品種酒米「兵庫錦」"),
        item("兵庫県", "渡船2号", category: .sake, isProOnly: true, hint: "幻の酒米「渡船2号」を復活させた限定純米酒"),
        item("兵庫県", "兵庫恋錦", category: .sake, isProOnly: true, hint: "兵庫の自然で育まれた恋錦仕込み"),
        item("兵庫県", "Hyogo Sake85", category: .sake, isProOnly: true, hint: "兵庫県オリジナルの次世代酒米「Hyogo Sake 85」"),
        item("兵庫県", "但馬強力", category: .sake, isProOnly: true, hint: "香住鶴などの但馬地方の力強い酒米"),
        item("兵庫県", "神力", category: .sake, isProOnly: true, hint: "伝統の古品種「神力」を用いた味わい深い酒"),
        item("奈良県", "山田錦", category: .sake, hint: "風の森 (油長酒造)、みむろ杉 (今西酒造)"),
        item("奈良県", "露葉風", category: .sake, isProOnly: true, hint: "奈良県オリジナルの酒米「露葉風」 (風の森など)"),
        item("奈良県", "なら酒1504", category: .sake, isProOnly: true, hint: "奈良の新しい県産米を用いた日本酒"),
        item("和歌山県", "山田錦", category: .sake, hint: "紀土 (平和酒造)、南方 の山田錦"),
        item("和歌山県", "五百万石", category: .sake, isProOnly: true, hint: "紀土 五百万石純米吟醸"),
        item("和歌山県", "玉栄", category: .sake, isProOnly: true, hint: "和歌山の地酒蔵が手掛ける玉栄仕込み"),
        item("鳥取県", "強力", category: .sake, hint: "鷹勇 (大谷酒造)、日おろし、諏訪泉 の強力"),
        item("鳥取県", "山田錦", category: .sake, isProOnly: true, hint: "稲田姫、弁慶の泣き所 等の山田錦"),
        item("鳥取県", "五百万石", category: .sake, isProOnly: true, hint: "千代むすび の五百万石"),
        item("鳥取県", "玉栄", category: .sake, isProOnly: true, hint: "日置桜 の玉栄"),
        item("島根県", "五百万石", category: .sake, hint: "月山、李白 の五百万石"),
        item("島根県", "山田錦", category: .sake, isProOnly: true, hint: "王祿、隠岐誉 の山田錦"),
        item("島根県", "佐香錦", category: .sake, isProOnly: true, hint: "日本酒発祥の地・佐香にちなんだ酒米「佐香錦」"),
        item("島根県", "改良雄町", category: .sake, isProOnly: true, hint: "島根独自の改良雄町を用いた濃厚な純米酒"),
        item("島根県", "縁の舞", category: .sake, isProOnly: true, hint: "島根の縁結びを彩る酒米「縁の舞」"),
        item("島根県", "改良八反流", category: .sake, isProOnly: true, hint: "旨味のある島根の地酒の定番酒米"),
        item("島根県", "神の舞", category: .sake, isProOnly: true, hint: "神話の国・島根のオリジナル酒米"),
        item("岡山県", "雄町", category: .sake, hint: "赤磐雄町、御前酒、竹林、十八盛 などの雄町仕込み"),
        item("岡山県", "山田錦", category: .sake, isProOnly: true, hint: "備前雄町と並ぶ岡山の山田錦"),
        item("岡山県", "赤磐雄町", category: .sake, isProOnly: true, hint: "雄町の最高峰産地「赤磐」の特撰銘柄"),
        item("岡山県", "吟のさと", category: .sake, isProOnly: true, hint: "岡山県生まれの短稈酒米「吟のさと」"),
        item("広島県", "八反錦1号", category: .sake, hint: "宝剣、雨後の月、賀茂鶴 の八反錦"),
        item("広島県", "山田錦", category: .sake, isProOnly: true, hint: "酔心、富久長 の山田錦"),
        item("広島県", "八反35号", category: .sake, isProOnly: true, hint: "天寶一、竹鶴 の八反35号"),
        item("広島県", "千本錦", category: .sake, isProOnly: true, hint: "雨後の月、富久長 の千本錦"),
        item("広島県", "萌えいぶき", category: .sake, isProOnly: true, hint: "広島のユニークな新酒米のお酒"),
        item("広島県", "改良雄町", category: .sake, isProOnly: true, hint: "広島の蔵元が好む改良雄町のふくよかな酒"),
        item("広島県", "こいおまち", category: .sake, isProOnly: true, hint: "広島カープ名にちなんだ酒米「こいおまち」"),
        item("山口県", "西都の雫", category: .sake, hint: "東洋美人 (澄川酒造場)、五橋 の西都の雫"),
        item("山口県", "山田錦", category: .sake, isProOnly: true, hint: "獺祭 (旭酒造：磨き二割三分など) の山田錦"),
        item("山口県", "白鶴錦", category: .sake, isProOnly: true, hint: "獺祭 白鶴錦"),
        item("徳島県", "山田錦", category: .sake, isProOnly: true, hint: "芳水、阿波の山田錦"),
        item("徳島県", "吟のさと", category: .sake, isProOnly: true, hint: "阿芳水の吟のさと仕込み"),
        item("香川県", "山田錦", category: .sake, isProOnly: true, hint: "凱陣 (丸尾本店) の山田錦"),
        item("香川県", "雄町", category: .sake, isProOnly: true, hint: "讃岐の金陵 雄町純米"),
        item("愛媛県", "しずく媛", category: .sake, hint: "石鎚、京ひな のしずく媛"),
        item("愛媛県", "山田錦", category: .sake, isProOnly: true, hint: "小富士、梅美人 の山田錦"),
        item("高知県", "吟の夢", category: .sake, hint: "酔鯨、美丈夫 の高知産酒米「吟の夢」"),
        item("高知県", "土佐麗", category: .sake, isProOnly: true, hint: "南、安芸虎 の土佐麗 (とさうらら)"),
        item("高知県", "山田錦", category: .sake, isProOnly: true, hint: "司牡丹、亀泉 の山田錦"),
        item("高知県", "風鳴子", category: .sake, isProOnly: true, hint: "高知の爽やかな風土を映す風鳴子"),
        item("福岡県", "吟のさと", category: .sake, hint: "庭のうぐいす、田中六五 (白糸酒造)"),
        item("福岡県", "山田錦", category: .sake, isProOnly: true, hint: "喜多屋、若波 の山田錦"),
        item("福岡県", "壽限無", category: .sake, isProOnly: true, hint: "山田錦と夢の香から生まれた福岡の「壽限無」"),
        item("福岡県", "雄町", category: .sake, isProOnly: true, hint: "田中六五 などの福岡産雄町酒"),
        item("佐賀県", "さがの華", category: .sake, hint: "鍋島 (富久千代酒造)、東一 のさがの華"),
        item("佐賀県", "山田錦", category: .sake, isProOnly: true, hint: "鍋島 特別純米 (山田錦)"),
        item("長崎県", "山田錦", category: .sake, isProOnly: true, hint: "六十餘洲 (今里酒造) の山田錦"),
        item("熊本県", "華錦", category: .sake, hint: "香露、美少年 の華錦"),
        item("熊本県", "山田錦", category: .sake, isProOnly: true, hint: "産土 (山田錦：花の香酒造)"),
        item("熊本県", "神力", category: .sake, isProOnly: true, hint: "産土 神力 (古代米の復活銘柄)"),
        item("熊本県", "吟のさと", category: .sake, isProOnly: true, hint: "瑞鷹、通潤 の吟のさと"),
        item("大分県", "五百万石", category: .sake, hint: "西の関 (萱島酒造) の五百万石"),
        item("大分県", "山田錦", category: .sake, isProOnly: true, hint: "鷹来屋、ちえびじん の山田錦"),
        item("大分県", "若水", category: .sake, isProOnly: true, hint: "大分の蔵元が醸す若水仕込み"),
        item("大分県", "雄町", category: .sake, isProOnly: true, hint: "ちえびじん 雄町純米"),
        item("宮崎県", "山田錦", category: .sake, hint: "千徳酒造の宮崎産山田錦仕込み"),
        item("宮崎県", "はなかぐら", category: .sake, isProOnly: true, hint: "宮崎県オリジナルの酒米「はなかぐら」"),
        item("宮崎県", "ちほのまい", category: .sake, isProOnly: true, hint: "高千穂の豊かな水と米で造る純米酒"),
        item("鹿児島県", "山田錦", category: .sake, hint: "焼酎蔵が本気で造る鹿児島の日本酒 (山元酒造など)"),
        item("沖縄県", "一般米（食用米）", category: .sake, isProOnly: true, hint: "泡盛の技術を応用した沖縄のレアな日本酒や米発酵酒")
    ]

    // MARK: Beer Definitions

    private static let beerDefinitions: [CollectionItemDefinition] = [
        item("ドイツ", "ピルスナー", category: .beer, hint: "ラーデベルガー、ヴェルティンス (ジャーマンピルスナー)"),
        item("ドイツ", "ヴァイツェン（ヘーフェヴァイツェン）", category: .beer, hint: "パウラーナー、エルディンガー、フランツィスカーナー"),
        item("ドイツ", "ボック", category: .beer, hint: "アインベッカー・ウルボック"),
        item("ドイツ", "シュバルツ", category: .beer, hint: "クヴェッスチェル・シュバルツビア"),
        item("チェコ", "ピルスナー", category: .beer, hint: "ピルスナーウルケル (元祖ピルスナー)"),
        item("ドイツ", "ボヘミアン・ピルスナー", category: .beer, isProOnly: true, hint: "チェコ伝統スタイルの麦芽風味豊かなラガー"),
        item("ドイツ", "デュンケル", category: .beer, isProOnly: true, hint: "アインベッカー・デュンケル"),
        item("ドイツ", "ドッペルボック", category: .beer, isProOnly: true, hint: "アヴェンティヌス (エイブラinger)"),
        item("ドイツ", "メルツェン / オクトーバーフェスト", category: .beer, isProOnly: true, hint: "ホフブロイ、パウラーナーのオクトーバーフェストビール"),
        item("ドイツ", "ラオハス（燻製ビール）", category: .beer, isProOnly: true, hint: "シュレンケルラ・ラオホビア (バンベルク)"),
        item("ドイツ", "ケルシュ", category: .beer, isProOnly: true, hint: "フリュー・ケルシュ (ケルン伝統の上面発酵ラガー)"),
        item("ドイツ", "アルトビール", category: .beer, isProOnly: true, hint: "デュッセルドルフの伝統的銅色エール (シューマッハ)"),
        item("ベルギー", "ベルジャンホワイト（ヴィットビール）", category: .beer, hint: "ヒューガルデン・ホワイト、ブルッグス・ボック"),
        item("ベルギー", "セゾン", category: .beer, hint: "セゾン・デュ・ポン (農家風ドライエール)"),
        item("ベルギー", "サワーエール", category: .beer, hint: "ロシュフォールやランビック系の酸味ビール"),
        item("ベルギー", "ベルジャン・ブロンド", category: .beer, isProOnly: true, hint: "デュヴェル (魔王と呼ばれる強アルコールビール)"),
        item("ベルギー", "ベルジャン・デュペル", category: .beer, isProOnly: true, hint: "ウェストマール・デュペル (修道院ビール)"),
        item("ベルギー", "ベルジャン・トリプル", category: .beer, isProOnly: true, hint: "シメイ・ホワイト、ウェストマール・トリプル"),
        item("ベルギー", "ベルジャン・クアドルペル", category: .beer, isProOnly: true, hint: "ロシュフォール10、シメイ・ブルー"),
        item("ベルギー", "ランビック", category: .beer, isProOnly: true, hint: "カンテール (自然発酵のグーズビール)"),
        item("ベルギー", "フラダース・レッドエール", category: .beer, isProOnly: true, hint: "デュシャス・デ・ブルゴーニュ (木樽熟成の赤ビール)"),
        item("ベルギー", "フルーツビール", category: .beer, isProOnly: true, hint: "リーフマンス (チェリーやフランボワーズ)"),
        item("イギリス", "イングリッシュ・ペールエール", category: .beer, hint: "バス・ペールエール (伝統的エール)"),
        item("イギリス", "ポーター", category: .beer, hint: "サミュエル・スミス・ポーター"),
        item("イギリス", "スタウト", category: .beer, hint: "オートミールスタウト (サミュエル・スミス)"),
        item("アイルランド", "アイリッシュ・スタウト", category: .beer, hint: "ギネス (Guinness：世界一有名なスタウト)"),
        item("イギリス", "ビター / ESB", category: .beer, isProOnly: true, hint: "フラーズ ESB (Extra Special Bitter)"),
        item("イギリス", "イングリッシュ・IPA", category: .beer, isProOnly: true, hint: "ホップが香る伝統的なイギリス式IPA"),
        item("イギリス", "インペリアルスタウト", category: .beer, isProOnly: true, hint: "サミュエル・スミス・インペリアルスタウト"),
        item("イギリス", "バーレイワイン", category: .beer, isProOnly: true, hint: "ワインのように熟成させる高アルコールエール"),
        item("アメリカ", "IPA", category: .beer, hint: "シエラネバダ・トーパー、ストーン・IPA"),
        item("アメリカ", "ヘイジーIPA（ニューイングランドIPA）", category: .beer, hint: "トリージェント、シカゴ発祥の濁り系ジューシーIPA"),
        item("アメリカ", "ダブルIPA（インペリアルIPA）", category: .beer, hint: "ロシアン・リヴァー「プラニー・ザ・エルダー」"),
        item("アメリカ", "アメリカン・ペールエール", category: .beer, hint: "シエラネバダ・ペールエール (伝説的クラフトビール)"),
        item("アメリカ", "トリプルIPA", category: .beer, isProOnly: true, hint: "アルコールとホップが極限まで高められた爆弾級IPA"),
        item("アメリカ", "セッションIPA", category: .beer, isProOnly: true, hint: "低アルコールで飲みやすいホップ香豊かなIPA"),
        item("アメリカ", "ブラックIPA", category: .beer, isProOnly: true, hint: "黒い見た目と強烈なホップ香を併せ持つ変種IPA"),
        item("アメリカ", "アメリカン・ラガー", category: .beer, isProOnly: true, hint: "バドワイザー、クアーズ、ミラー等"),
        item("アメリカ", "サワーエール", category: .beer, isProOnly: true, hint: "フルーツピューレを加えた近代的な酸っぱいエール"),
        item("アメリカ", "ゴーゼ", category: .beer, isProOnly: true, hint: "塩とコリアンダーを使用したドイツ発祥の酸味ビール"),
        item("アメリカ", "ミルクスタウト（オートミールスタウト）", category: .beer, isProOnly: true, hint: "ラウト・ミルクスタウト (乳糖由来のまろやかさ)"),
        item("アメリカ", "フルーツビール", category: .beer, isProOnly: true, hint: "各種クラフトブルワリーによる果汁たっぷりエール"),
        item("日本", "ピルスナー", category: .beer, hint: "サッポロ黒ラベル、キリン一番搾り、よなよな等に対抗するクラフトピルス"),
        item("日本", "IPA", category: .beer, hint: "よなよなエール「インドの青鬼」、ベアードビール"),
        item("日本", "ヘイジーIPA（ニューイングランドIPA）", category: .beer, hint: "伊勢角屋麦酒、うちゅうブルーイング のヘイジー"),
        item("日本", "ヴァイツェン（ヘーフェヴァイツェン）", category: .beer, hint: "銀河高原ビール、箕面ビール ヴァイツェン"),
        item("日本", "イングリッシュ・ペールエール", category: .beer, isProOnly: true, hint: "常陸野ネストビール (木内酒造)"),
        item("日本", "フルーツビール", category: .beer, isProOnly: true, hint: "箕面ビール「おさるのIPA / 桃のヴァイツェン」"),
        item("デンマーク", "インペリアルスタウト", category: .beer, isProOnly: true, hint: "ミッケラー (Mikkeller) の変態的ハイアルコールビール"),
        item("エストニア", "ポーター", category: .beer, isProOnly: true, hint: "ポホヤ (Pohjala) の世界的高評価バルティックポーター")
    ]
}
