import worker from "./entry";
import { applyLiveCounts, needsLiveCounts, neutralizeStaleCounts, type LiveCounts } from "./live-counts";
import { isArticleKind, sourceKindOf } from "./source-kinds";
import {
  PROFILE_CATEGORIES,
  loadCategoryProfiles,
  loadSiteSummary,
  renderProfilesHtml,
  renderSourceBreakdownHtml,
  type SiteSummary,
} from "./product-profiles";
import { createCacheContext, versioned, type CacheContext } from "./d1-cache";

// CF_VERSION_METADATA (wrangler.jsonc "version_metadata") names the deployed Worker version; cache keys use it.
type WorkerEnv = Parameters<typeof worker.fetch>[1] & { CF_VERSION_METADATA?: { id?: string } };

const EAR_HOME_CARD = `<article class="research-card">
<div class="article-badge">犬用イヤークリーナー</div>
<h3>犬用イヤークリーナー6商品を公開体験で比較</h3>
<p>垂れ耳・耳掃除嫌い・におい・汚れ・低刺激など、選び方が分かる公開体験を6商品で整理しました。</p>
<div class="research-summary"><div class="research-stat"><b>50</b><span>公開体験</span></div><div class="research-stat"><b>6</b><span>比較商品</span></div><div class="research-stat"><b>6軸</b><span>選び方</span></div></div>
<div class="breed-list"><span class="breed">ゴールデン</span><span class="breed">トイプードル</span><span class="breed">チワックス</span><span class="breed">垂れ耳</span></div>
<a class="read-button" href="dog-ear-cleaner">うちの子向けイヤークリーナーを見る →</a>
</article>`;

const WEBSITE_SCHEMA = `<script type="application/ld+json" data-inu-website-schema>
{
  "@context": "https://schema.org",
  "@type": "WebSite",
  "url": "https://inu-taikenki.com/",
  "name": "犬用品みんなの体験記",
  "alternateName": "犬体験記",
  "inLanguage": "ja"
}
</script>`;

const FAVICON_LINKS = `<link rel="icon" type="image/png" sizes="96x96" href="/favicon-96.png">
<link rel="icon" type="image/svg+xml" href="/site-icon.svg">
<link rel="shortcut icon" href="/favicon.ico">
<link rel="apple-touch-icon" href="/apple-touch-icon.svg">
<link rel="manifest" href="/site.webmanifest">`;

// Pages not listed here keep the <title> written in their HTML file.
// /auto-feeder, /pet-dryer, /dog-nail-grinder and the four brush pages were removed on 2026-10-01 so that the
// query-matching titles that were live before 2026-09-14 (「〇〇とは？」「選び方」「違い」) are served again.
const SEO_TITLES: Record<string, string> = {
  "/": "犬用品の公開体験750件を犬種・条件別に比較｜犬体験記",
  "/index": "犬用品の公開体験750件を犬種・条件別に比較｜犬体験記",
  "/dog-shampoo": "低刺激・保湿・仕上がりから選ぶ犬用シャンプー｜複数サイトの実体験を横断比較",
  "/dog-conditioner": "毛質・仕上がりから選ぶ犬用コンディショナー｜複数サイトの実体験を横断比較",
  "/dog-nail-clipper": "ギロチン・ニッパーの違いから選ぶ犬用爪切り｜複数サイトの実体験を横断比較",
  "/dog-clipper": "全身・足裏・怖がり犬から選ぶ犬用バリカン｜複数サイトの実体験を横断比較",
  "/dog-toothbrush": "小さい口・歯磨き嫌いから選ぶ犬用歯ブラシ｜公開レビューの実体験を横断比較",
  "/dog-toothpaste": "味・香り・歯磨き嫌いから選ぶ犬用歯磨きジェル・歯磨き粉｜公開レビューを横断比較",
  "/dog-dental-chew": "噛む時間・サイズ・カロリーから選ぶ犬用デンタルガム｜公開レビューを横断比較",
  "/dog-ear-cleaner": "垂れ耳・低刺激・耳掃除嫌いから選ぶ犬用イヤークリーナー｜公開レビューを横断比較",
  "/dog-harness": "引っ張り・すっぽ抜け・気管への負担から選ぶ犬用ハーネス｜公開レビューを横断比較",
  "/dog-step": "段差の高さ・滑り・ずれから選ぶ犬用ステップ・スロープ｜公開レビューを横断比較",
  "/dog-carry-bag": "スリング・トート・リュックから選ぶ犬用キャリーバッグ｜公開レビューを横断比較",
  "/dog-toilet-tray": "メッシュ・壁付き・高床式・段差なしから選ぶ犬用トイレトレー｜公開レビューを横断比較",
  "/dog-collar": "クッション・本革・チョーカー・ハーフチョーク・光る首輪から選ぶ犬用首輪｜公開レビューを横断比較",
  "/dog-circle": "メッシュ・連結パネル・据え置き・トレー付き・トイレ別から選ぶ犬用サークル・ケージ｜公開レビューを横断比較",
  "/dog-pet-sheet": "薄型・厚型・炭入り・香り付き・洗えるタイプから選ぶ犬用ペットシーツ｜公開レビューを横断比較",
  "/dog-crate": "上から開くハード・前扉のハード・大型犬用・ソフトから選ぶ犬用クレート｜公開レビューを横断比較",
  "/dog-drive-box": "箱型・ベッド型・後部座席シート・シートベルトから選ぶ犬のドライブ用品｜公開レビューを横断比較",
};

const SEO_DESCRIPTIONS: Record<string, string> = {
  "/pet-dryer": "Amazon・楽天など複数サイトの公開口コミ・体験を横断整理。犬種・サイズ・毛質ごとに、風量・音への反応・乾燥時間・ハンズフリーの使いやすさを比較し、うちの子に近い実体験から選べます。",
  "/brush-slicker": "犬用スリッカーブラシとは？細い金属ピンで毛玉・もつれをほぐすブラシです。ソフト・ハードの硬さ、ピンの長さ、コームやピンブラシとの違いを整理し、トイプードル・ポメラニアン・柴犬など犬種が分かる公開口コミから比較できます。",
  "/brush-pin": "犬用ピンブラシとは？長めの金属ピンで長毛を広く整える、毎日のお手入れ向きのブラシです。スリッカーとの違い、ピンの長さの選び方を整理し、ゴールデン・ポメラニアン・トイプードルなど犬種が分かる公開体験から比較できます。",
  "/brush-undercoat": "楽天レビュー・Xなど複数の公開情報から犬用アンダーコートブラシの体験を横断整理。柴犬・コーギー・レトリバーなどダブルコート犬を中心に、換毛期の抜け毛、下毛の取れ方、嫌がり方、スリッカーとの違いを比較し、うちの子に近い実体験から選べます。",
  "/brush-comb": "楽天レビューなどの公開情報から犬用コームの体験を横断整理。トイプードル・マルチーズなど犬種や毛質ごとに、毛玉・もつれ、スリッカー後の仕上げ、根元確認、顔・足まわりでの使いやすさを比較し、うちの子に近い実体験から選べます。",
  "/dog-shampoo": "楽天・Yahoo!ショッピングなど複数サイトの犬用シャンプーの公開口コミ・体験を横断整理。短毛・長毛など毛質ごとに、低刺激・保湿・香り・泡立ち・すすぎやすさ・仕上がりを比較し、うちの子に近い実体験から選べます。",
  "/dog-conditioner": "Amazon・楽天など複数サイトの犬用コンディショナー・トリートメントの公開口コミ・体験を横断整理。長毛・短毛など毛質ごとに、ふわふわ・しっとり、毛玉、静電気、香りを比較し、うちの子に近い実体験から選べます。",
  "/dog-nail-clipper": "犬用爪切り4商品をメーカー・販売元の公表仕様で比較。ZANのギロチン・ニッパー式とPetioのハサミ式について、型番、対応する犬のサイズ、操作の違いを出典付きで整理。公開レビューの感想は仕様情報と分けて紹介します。",
  "/dog-nail-grinder": "Yahoo!ショッピング・海外小売レビュー・Redditなど複数の公開情報から犬用電動爪やすりの体験を横断整理。怖がり犬・黒い爪・大型犬などの条件ごとに、音・振動、削る速さ、太い爪への対応、使いやすさを比較し、うちの子に近い実体験から選べます。",
  "/dog-clipper": "楽天市場・Yahoo!ショッピングなど複数サイトの公開口コミ・体験を横断整理。犬種・年齢ごとに、全身用と足裏・顔まわり用の違い、音・振動、切れ味、怖がり犬やシニア犬での使いやすさを比較し、うちの子に近い実体験から選べます。",
  "/auto-feeder": "Yahoo!ショッピング・楽天市場・メーカー情報・Xなど複数の公開情報を横断整理。犬種・年齢・留守番スタイルごとに、給餌スケジュール、1回量、容量、停電・Wi-Fi切断時の動作、カメラ機能を比較し、うちの子に近い実体験から選べます。",
  "/dog-toothbrush": "楽天市場の公開購入者レビューとメーカー公式情報をもとに、犬用歯ブラシ6商品の体験を整理。小型犬・小さい口、毛のやわらかさ、歯磨き嫌い、シニア、噛み癖などを比較し、うちの子に近い実体験から選べます。",
  "/dog-toothpaste": "楽天市場の公開購入者レビューとメーカー公式情報をもとに、犬用歯磨きジェル・歯磨き粉6商品の体験を整理。味・香り、ジェルとペーストの違い、歯磨き嫌い、子犬、シニアなどを比較し、うちの子に近い実体験から選べます。",
  "/dog-dental-chew": "楽天市場の公開購入者レビューとメーカー公式情報をもとに、犬用デンタルガム6商品の体験を整理。噛む時間、サイズ、子犬・シニア、口臭ケア、カロリー、丸飲みしやすさなどを比較し、うちの子に近い実体験から選べます。",
  "/dog-ear-cleaner": "楽天市場の公開購入者レビューとメーカー・販売元情報をもとに、犬用イヤークリーナー6商品の体験を整理。垂れ耳、刺激の少なさ、香り、におい・汚れ、耳掃除嫌い、容量などを比較し、うちの子に近い実体験から選べます。",
  "/dog-harness": "楽天市場・Yahoo!ショッピングの公開購入者レビューを生成AIで要約し、犬用ハーネス32商品を整理。運営者が使った体験ではありません。引っ張り癖、後ずさりでのすっぽ抜け、気管・咳への配慮、脇の擦れ、装着のしやすさ、サイズの合わせ方を、犬種や体重が分かる公開レビューから比較できます。",
  "/dog-step": "楽天市場の公開購入者レビュー118件を生成AIで要約し、ソファやベッド用の犬用ステップ・スロープ12商品を整理。運営者が使った体験ではありません。段差の高さと段数、踏み面の奥行き・幅、表面の滑りやすさ、本体のずれ、クッションの硬さ、カバーの洗いやすさを、犬種や年齢が分かる公開レビューから比較できます。",
  "/dog-carry-bag": "楽天市場の公開購入者レビュー137件を生成AIで要約し、小型犬用のスリング・トート・リュック型キャリー12商品を整理。運営者が使った体験ではありません。サイズの選び方、移動の長さ、肩や腰への負担、外が見えるかどうか、におい、ファスナーやストッパーなどの細部を、犬種や体重が分かる公開レビューから比較できます。",
  "/dog-toilet-tray": "楽天市場の公開購入者レビュー128件を生成AIで要約し、メッシュ・壁付き・高床式・段差なしの犬用トイレトレー11商品を整理。運営者が使った体験ではありません。シートを噛む・引き出す子犬、足上げや端でのはみ出し、肉球の足跡、シニア犬の段差など、困りごと別の向き不向きと、壊れた・乗らなかった例を公開レビューから比較できます。",
  "/dog-collar": "楽天市場の公開購入者レビュー92件を生成AIで要約し、クッション首輪・本革のベルト式・細いチョーカー・ハーフチョーク・光る首輪の犬用首輪9商品を整理。運営者が使った体験ではありません。首回りの測り方と素材の厚み、頭から抜ける・後ずさり、余ったベルトを噛む、革の色移り、夜の散歩での見えやすさを、犬種や体重が分かる公開レビューから比較できます。",
  "/dog-circle": "楽天市場の公開購入者レビュー118件を生成AIで要約し、布のメッシュサークル・連結パネル・据え置きのスチールケージ・トレー付きケージ・トイレ別ケージの犬用サークル・ケージ10商品を整理。運営者が使った体験ではありません。子犬のすり抜けと柵の間隔、飛び越えと屋根、前脚の挟まり、重さとずれ、トイレの置き方、老犬の徘徊での使い方を、犬種や体重が分かる公開レビューから比較できます。",
  "/dog-pet-sheet": "楽天市場の公開購入者レビュー69件を生成AIで要約し、薄型・厚型（炭入り）・超厚型・香り付き／無香・洗えるシーツの犬用ペットシーツ8商品を整理。運営者が使った体験ではありません。大型犬や量の多い尿での漏れ、踏んだときの足の汚れ、消臭とにおい残り、シートを破る・食べる犬、老犬のはみ出し、サイズの選び方を、犬種や体重が分かる公開レビューから比較できます。",
  "/dog-crate": "楽天市場の公開購入者レビュー88件を生成AIで要約し、上からも開くハードクレート・前扉のハードクレート・大型犬用ケンネル・折りたたみのソフトクレートの犬用クレート10商品を整理。運営者が使った体験ではありません。座れる高さと寝そべる長さでのサイズ選び、SとMの迷いどころ、留め具や扉・鍵の弱点、かじる犬と壊す犬、車での固定と運ぶ重さ、避難用の選び方を、犬種や体重が分かる公開レビューから比較できます。",
  "/dog-drive-box": "楽天市場の公開購入者レビュー124件を生成AIで要約し、犬用ドライブボックス・ドライブベッド・後部座席用ドライブシート・犬用シートベルトの9商品を整理。運営者が使った体験ではありません。車酔いしやすい犬の様子、座席への固定、サイズと車種の相性、飛び出し防止リードの絡まり、におい、大型犬向けの底板などを、犬種や体重が分かる公開レビューから比べられます。",
};

type RelatedGuideLink = {
  href: string;
  label: string;
  note: string;
};

type RelatedGuideConfig = {
  title: string;
  links: RelatedGuideLink[];
};

const DISCOVERY_GUIDES: RelatedGuideLink[] = [
  { href: "/dog-brushing-dislike", label: "ブラッシングを嫌がるとき", note: "逃げる・噛む・痛がる原因とブラシ選びを整理" },
  { href: "/dog-nail-care-dislike", label: "爪切りを嫌がるとき", note: "パチン音・黒い爪・電動やすりを比較" },
  { href: "/dog-toothbrushing-dislike", label: "歯磨きを嫌がるとき", note: "歯ブラシ・ジェル・デンタルガムを使い分け" },
  { href: "/dog-home-shampoo-guide", label: "おうちシャンプーの手順", note: "ブラシからシャンプー、コンディショナー、乾燥まで" },
  { href: "/breed-toy-poodle", label: "トイプードルの公開体験", note: "犬種欄に明記された体験だけをカテゴリ横断で表示" },
];

const TOY_POODLE_GUIDE: RelatedGuideLink = {
  href: "/breed-toy-poodle",
  label: "トイプードルの公開体験",
  note: "犬種欄にトイプードルと明記された体験だけをカテゴリ横断で表示",
};

const BRUSHING_DISLIKE_GUIDE: RelatedGuideLink = {
  href: "/dog-brushing-dislike",
  label: "ブラッシングを嫌がるとき",
  note: "逃げる・噛む・痛がるときの確認ポイント",
};

// Guide pages link to each other (never to themselves) so each one is reachable from more than the homepage.
function discoveryGuidesExcept(href: string): RelatedGuideLink[] {
  return DISCOVERY_GUIDES.filter((link) => link.href !== href);
}

const OTHER_GUIDES_TITLE = "ほかの困りごと・犬種から探す";

// Spec-based buying guides (official manufacturer specs, no experience reviews). Linked to each other and from the closest existing pages.
const CRATE_GUIDE: RelatedGuideLink = { href: "/dog-crate-size-guide", label: "小型犬用ハードクレートの選び方", note: "内寸・入口・持ち運ぶ重さを公式仕様で比較" };
const GATE_GUIDE: RelatedGuideLink = { href: "/dog-indoor-gate-fit-guide", label: "犬用室内ゲートの選び方", note: "設置幅・足元・すき間を公式仕様で比較" };
const PET_SHEET_GUIDE: RelatedGuideLink = { href: "/dog-pet-sheet-cost-guide", label: "犬用ペットシーツの選び方", note: "交換枚数と送料込み単価から30日費用を計算" };
const LEAD_GUIDE: RelatedGuideLink = { href: "/dog-lead-guide", label: "犬のリードの選び方", note: "伸縮・ショルダーを公開レビューから比較" };
const CARRY_BAG_GUIDE: RelatedGuideLink = { href: "/dog-carry-bag", label: "犬用キャリーバッグ・スリングの比較", note: "スリング・トート・リュックを公開レビューから比較" };
const TOILET_TRAY_GUIDE: RelatedGuideLink = { href: "/dog-toilet-tray", label: "犬用トイレトレーの比較", note: "メッシュ・壁付き・高床式・段差なしを公開レビューから比較" };
const COLLAR_GUIDE: RelatedGuideLink = { href: "/dog-collar", label: "犬用首輪の比較", note: "クッション・本革・チョーカー・ハーフチョーク・光る首輪を公開レビューから比較" };
const CIRCLE_GUIDE: RelatedGuideLink = { href: "/dog-circle", label: "犬用サークル・ケージの比較", note: "メッシュ・連結パネル・据え置き・トレー付き・トイレ別を公開レビューから比較" };
const CRATE_REVIEW_GUIDE: RelatedGuideLink = { href: "/dog-crate", label: "犬用クレートの比較", note: "上から開くハード・前扉のハード・大型犬用・ソフトを公開レビューから比較" };
const PET_SHEET_REVIEW_GUIDE: RelatedGuideLink = { href: "/dog-pet-sheet", label: "犬用ペットシーツの比較", note: "薄型・厚型・炭入り・香り・洗えるタイプを公開レビューから比較" };
const DRIVE_GUIDE: RelatedGuideLink = { href: "/dog-drive-box", label: "犬用ドライブボックス・シートの比較", note: "箱型・ベッド型・後部座席シート・シートベルトを公開レビューから比較" };
const WINTER_WEAR_GUIDE: RelatedGuideLink = { href: "/dog-winter-wear-guide", label: "犬の冬服の選び方", note: "ジャケット・ニット・ベストを公開レビューから比較" };
const TOY_GUIDE: RelatedGuideLink = { href: "/dog-toy-guide", label: "犬のおもちゃの選び方", note: "知育・ロープ・ボールを公開レビューから比較" };
const STEP_GUIDE: RelatedGuideLink = { href: "/dog-step", label: "犬用ステップ・スロープの比較", note: "段差の高さ・滑り・ずれを公開レビューから比較" };
const SLOW_FEEDER_GUIDE: RelatedGuideLink = { href: "/dog-slow-feeder-guide", label: "犬の早食い防止フードボウルの選び方", note: "凹凸・肉球型・迷路タイプを公開レビューから比較" };
const FLOOR_SLIP_GUIDE: RelatedGuideLink = { href: "/dog-floor-slip-guide", label: "犬の床の滑り止めの選び方", note: "タイルマット・ロールマット・塗るタイプを公開レビューから比較" };
const PAW_CARE_GUIDE: RelatedGuideLink = { href: "/dog-paw-care-guide", label: "犬の肉球ケアクリーム・バームの選び方", note: "冬の乾燥・舐める子・保管の注意を公開レビューから比較" };
const RAINCOAT_GUIDE: RelatedGuideLink = { href: "/dog-raincoat-guide", label: "犬のレインコートの選び方", note: "サイズ・着せ方・フードの有無を公開レビューから比較" };
const TOWEL_GUIDE: RelatedGuideLink = { href: "/dog-towel-dry-guide", label: "犬の吸水タオルの選び方", note: "グローブ付き・大判・サイズ違いを公開レビューから比較" };
const ELIZABETH_COLLAR_GUIDE: RelatedGuideLink = { href: "/dog-elizabeth-collar-guide", label: "犬のエリザベスカラー・術後服の選び方", note: "布製カラーの長さ・サイズと術後服を公開レビューから比較" };
const MANNER_WEAR_GUIDE: RelatedGuideLink = { href: "/dog-manner-wear-guide", label: "犬のマナーベルト・マナーパンツの選び方", note: "洗える布タイプのサイズ・吸水量・ずれを公開レビューから比較" };
const WINTER_BED_GUIDE: RelatedGuideLink = { href: "/dog-winter-bed-guide", label: "犬の冬のあったか寝床の選び方", note: "ホットカーペット・湯たんぽ・もぐれるベッドを公開レビューから比較" };
const WATER_DISPENSER_GUIDE: RelatedGuideLink = { href: "/dog-water-dispenser-guide", label: "犬の給水器の選び方", note: "タンク式・ケージ取付・ノズル式ボトルを公開レビューから比較" };
const SHOES_GUIDE: RelatedGuideLink = { href: "/dog-shoes-guide", label: "犬の靴・靴下の選び方", note: "ゴム底シューズ・布ブーツ・滑り止め靴下を公開レビューから比較" };
const WALK_MANNER_GUIDE: RelatedGuideLink = { href: "/dog-walk-manner-guide", label: "犬の散歩のマナー用品の選び方", note: "うんち処理袋・防臭袋・おしっこ用ボトルを公開レビューから比較" };
const FOOD_BOWL_GUIDE: RelatedGuideLink = { href: "/dog-food-bowl-guide", label: "犬のフードボウル・食器台の選び方", note: "高さ調節・昇降式・傾斜付き陶器を公開レビューから比較" };
const ID_TAG_GUIDE: RelatedGuideLink = { href: "/dog-id-tag-guide", label: "犬の迷子札・ネームタグの選び方", note: "直付け・革の首輪・鑑札ケースを公開レビューから比較" };
const PET_CART_GUIDE: RelatedGuideLink = { href: "/dog-pet-cart-guide", label: "犬のペットカートの選び方", note: "4輪・3way・3輪を公開レビューから比較" };
const NIGHT_LIGHT_GUIDE: RelatedGuideLink = { href: "/dog-night-walk-light-guide", label: "犬の夜の散歩ライトの選び方", note: "光る首輪・クリップ式ライトを公開レビューから比較" };
const BODY_WIPES_GUIDE: RelatedGuideLink = { href: "/dog-body-wipes-guide", label: "犬の体拭きシートの選び方", note: "大判・詰め替えなどを公開レビューから比較" };
const DRY_SHAMPOO_GUIDE: RelatedGuideLink = { href: "/dog-dry-shampoo-guide", label: "犬の水のいらないシャンプーの選び方", note: "泡・ミストの違いを公開レビューから比較" };
const WATER_BOTTLE_GUIDE: RelatedGuideLink = { href: "/dog-water-bottle-guide", label: "犬の散歩用・携帯給水ボトルの選び方", note: "ワンタッチ式を公開レビューから比較" };
const PILL_TREAT_GUIDE: RelatedGuideLink = { href: "/dog-pill-treat-guide", label: "犬の投薬補助おやつの選び方", note: "包む・塗るタイプを公開レビューから整理" };
const EYE_CARE_GUIDE: RelatedGuideLink = { href: "/dog-eye-care-guide", label: "犬の目もとケアローションの選び方", note: "涙やけ・目やに拭きを公開レビューから整理" };
const FOOD_STOCKER_GUIDE: RelatedGuideLink = { href: "/dog-food-stocker-guide", label: "犬のフードストッカー（保存容器）の選び方", note: "15kg・12kg・1.5kgの3商品を公開レビューから比較" };
const NOSEWORK_GUIDE: RelatedGuideLink = { href: "/dog-nosework-mat-guide", label: "犬のノーズワークマットの選び方", note: "形・大きさ・洗いやすさを公開レビューから比較" };
const BUYING_GUIDES_TITLE = "あわせて読みたい購入ガイド";

const RELATED_GUIDES: Record<string, RelatedGuideConfig> = {
  "/": { title: "困りごと・犬種から探す", links: DISCOVERY_GUIDES },
  "/index": { title: "困りごと・犬種から探す", links: DISCOVERY_GUIDES },
  "/review-search": { title: "条件検索とあわせて見る", links: DISCOVERY_GUIDES },
  "/review-insights": { title: "困りごと・犬種から探す", links: DISCOVERY_GUIDES },
  "/dog-size": { title: "困りごと・犬種からも探す", links: [...DISCOVERY_GUIDES, CRATE_GUIDE] },
  "/dog-crate-size-guide": { title: BUYING_GUIDES_TITLE, links: [CRATE_REVIEW_GUIDE, GATE_GUIDE, CIRCLE_GUIDE, PET_SHEET_GUIDE, WINTER_BED_GUIDE] },
  "/dog-winter-wear-guide": { title: "犬用品の選び方（購入ガイド）", links: [WINTER_BED_GUIDE, PAW_CARE_GUIDE] },
  "/dog-indoor-gate-fit-guide": { title: BUYING_GUIDES_TITLE, links: [CRATE_GUIDE, CIRCLE_GUIDE, PET_SHEET_GUIDE] },
  "/dog-pet-sheet-cost-guide": { title: BUYING_GUIDES_TITLE, links: [PET_SHEET_REVIEW_GUIDE, CRATE_GUIDE, GATE_GUIDE, TOILET_TRAY_GUIDE, MANNER_WEAR_GUIDE] },
  "/dog-harness": { title: "犬用品の選び方（購入ガイド）", links: [GATE_GUIDE, LEAD_GUIDE, COLLAR_GUIDE, TOY_GUIDE, WINTER_WEAR_GUIDE, PAW_CARE_GUIDE, RAINCOAT_GUIDE, WALK_MANNER_GUIDE, ID_TAG_GUIDE] },
  "/dog-step": { title: "犬用品の選び方（購入ガイド）", links: [GATE_GUIDE, CRATE_GUIDE, FLOOR_SLIP_GUIDE, PAW_CARE_GUIDE, ELIZABETH_COLLAR_GUIDE, SHOES_GUIDE] },
  "/dog-carry-bag": { title: "犬用品の選び方（購入ガイド）", links: [CRATE_GUIDE, CRATE_REVIEW_GUIDE, LEAD_GUIDE, DRIVE_GUIDE, PET_CART_GUIDE] },
  "/dog-drive-box": { title: "犬用品の選び方（購入ガイド）", links: [CARRY_BAG_GUIDE, CRATE_GUIDE, CRATE_REVIEW_GUIDE, PET_CART_GUIDE] },
  "/dog-toilet-tray": { title: "犬用品の選び方（購入ガイド）", links: [PET_SHEET_GUIDE, PET_SHEET_REVIEW_GUIDE, CRATE_GUIDE, FLOOR_SLIP_GUIDE, CIRCLE_GUIDE] },
  "/dog-circle": { title: "犬用品の選び方（購入ガイド）", links: [CRATE_GUIDE, CRATE_REVIEW_GUIDE, GATE_GUIDE, TOILET_TRAY_GUIDE, PET_SHEET_GUIDE, WATER_DISPENSER_GUIDE, FLOOR_SLIP_GUIDE] },
  "/dog-pet-sheet": { title: "犬用品の選び方（購入ガイド）", links: [PET_SHEET_GUIDE, TOILET_TRAY_GUIDE, MANNER_WEAR_GUIDE, CIRCLE_GUIDE, CRATE_GUIDE] },
  "/dog-crate": { title: "犬用品の選び方（購入ガイド）", links: [CRATE_GUIDE, CARRY_BAG_GUIDE, DRIVE_GUIDE, CIRCLE_GUIDE, ELIZABETH_COLLAR_GUIDE] },
  "/dog-collar": { title: "犬用品の選び方（購入ガイド）", links: [NIGHT_LIGHT_GUIDE, LEAD_GUIDE, WALK_MANNER_GUIDE, WINTER_WEAR_GUIDE] },
  "/auto-feeder": { title: "犬用品の選び方（購入ガイド）", links: [PET_SHEET_GUIDE, SLOW_FEEDER_GUIDE, FOOD_BOWL_GUIDE, WATER_DISPENSER_GUIDE] },
  "/dog-slow-feeder-guide": { title: "犬用品の選び方（購入ガイド）", links: [PILL_TREAT_GUIDE, NOSEWORK_GUIDE, FOOD_BOWL_GUIDE, WATER_DISPENSER_GUIDE, PET_SHEET_GUIDE] },
  "/dog-food-bowl-guide": { title: "犬用品の選び方（購入ガイド）", links: [FOOD_STOCKER_GUIDE, SLOW_FEEDER_GUIDE, WATER_DISPENSER_GUIDE] },
  "/dog-water-dispenser-guide": { title: "犬用品の選び方（購入ガイド）", links: [WATER_BOTTLE_GUIDE, FOOD_BOWL_GUIDE, SLOW_FEEDER_GUIDE] },
  "/dog-brushing-dislike": { title: OTHER_GUIDES_TITLE, links: discoveryGuidesExcept("/dog-brushing-dislike") },
  "/dog-nail-care-dislike": { title: OTHER_GUIDES_TITLE, links: discoveryGuidesExcept("/dog-nail-care-dislike") },
  "/dog-toothbrushing-dislike": { title: OTHER_GUIDES_TITLE, links: discoveryGuidesExcept("/dog-toothbrushing-dislike") },
  "/dog-home-shampoo-guide": { title: OTHER_GUIDES_TITLE, links: discoveryGuidesExcept("/dog-home-shampoo-guide") },
  "/breed-toy-poodle": { title: "困りごとからも探す", links: discoveryGuidesExcept("/breed-toy-poodle") },
  "/brush-guide": {
    title: "ブラッシング・お手入れで困ったら",
    links: [
      { href: "/dog-brushing-dislike", label: "ブラッシングを嫌がるとき", note: "嫌がり方から原因とブラシ選びを整理" },
      { href: "/dog-home-shampoo-guide", label: "おうちシャンプーの手順", note: "洗う前のブラッシングから乾燥まで確認" },
      TOY_POODLE_GUIDE,
    ],
  },
  "/brush-slicker": {
    title: "ブラッシングで困ったら",
    links: [BRUSHING_DISLIKE_GUIDE, TOY_POODLE_GUIDE],
  },
  "/brush-pin": {
    title: "ブラッシングで困ったら",
    links: [BRUSHING_DISLIKE_GUIDE, TOY_POODLE_GUIDE],
  },
  "/brush-comb": {
    title: "ブラッシングで困ったら",
    links: [BRUSHING_DISLIKE_GUIDE, TOY_POODLE_GUIDE],
  },
  "/dog-clipper": {
    title: "犬種からも探す",
    links: [TOY_POODLE_GUIDE],
  },
  "/brush-undercoat": {
    title: "ブラッシングで困ったら",
    links: [{ href: "/dog-brushing-dislike", label: "ブラッシングを嫌がるとき", note: "逃げる・噛む・痛がるときの確認ポイント" }],
  },
  "/dog-nail-clipper": {
    title: "爪ケアで困ったら",
    links: [{ href: "/dog-nail-care-dislike", label: "犬が爪切りを嫌がるとき", note: "手動爪切りと電動やすりを嫌がり方から比較" }],
  },
  "/dog-nail-grinder": {
    title: "爪ケアで困ったら",
    links: [{ href: "/dog-nail-care-dislike", label: "犬が爪切りを嫌がるとき", note: "手動爪切りと電動やすりを嫌がり方から比較" }],
  },
  "/dog-toothbrush": {
    title: "歯磨きで困ったら",
    links: [{ href: "/dog-toothbrushing-dislike", label: "犬が歯磨きを嫌がるとき", note: "歯ブラシ・ジェル・デンタルガムの使い分けを整理" }],
  },
  "/dog-toothpaste": {
    title: "歯磨きで困ったら",
    links: [{ href: "/dog-toothbrushing-dislike", label: "犬が歯磨きを嫌がるとき", note: "歯ブラシ・ジェル・デンタルガムの使い分けを整理" }],
  },
  "/dog-dental-chew": {
    title: "歯磨きで困ったら",
    links: [{ href: "/dog-toothbrushing-dislike", label: "犬が歯磨きを嫌がるとき", note: "歯ブラシ・ジェル・デンタルガムの使い分けを整理" }],
  },
  "/dog-shampoo": {
    title: "おうちシャンプーの流れも確認",
    links: [
      { href: "/dog-home-shampoo-guide", label: "犬のおうちシャンプー手順", note: "ブラッシングから洗浄、コンディショナー、乾燥まで" },
      TOY_POODLE_GUIDE,
      DRY_SHAMPOO_GUIDE,
    ],
  },
  "/dog-conditioner": {
    title: "おうちシャンプーの流れも確認",
    links: [{ href: "/dog-home-shampoo-guide", label: "犬のおうちシャンプー手順", note: "ブラッシングから洗浄、コンディショナー、乾燥まで" }],
  },
  "/dog-towel-dry-guide": { title: "犬用品の選び方（購入ガイド）", links: [EYE_CARE_GUIDE, BODY_WIPES_GUIDE, DRY_SHAMPOO_GUIDE] },
  "/dog-paw-care-guide": { title: "犬用品の選び方（購入ガイド）", links: [BODY_WIPES_GUIDE] },
  "/pet-dryer": {
    title: "おうちシャンプーの流れも確認",
    links: [{ href: "/dog-home-shampoo-guide", label: "犬のおうちシャンプー手順", note: "ブラッシングから洗浄、コンディショナー、乾燥まで" }, TOWEL_GUIDE],
  },
};

// Headline totals, the source breakdown and the count note all come from one cached summary (see d1-cache.ts).
// Before, readLiveCounts re-counted every review on every page view (4,954 rows each time).
function readSiteSummary(ctx: CacheContext): Promise<SiteSummary | null> {
  return versioned(ctx, "site-summary", () => loadSiteSummary(ctx.db), { cacheable: (summary) => !summary.partial, preferStale: (summary) => summary.partial })
    .catch(() => null);
}

async function readLiveCounts(ctx: CacheContext): Promise<LiveCounts | null> {
  return (await readSiteSummary(ctx))?.counts ?? null;
}

// GET responses of the read-only review API, cached per exact path + query string against the data version.
// Visitors still receive the same body and headers (including cache-control: no-store); only D1 is spared.
const CACHED_API_PATH = /^\/api\/(?:reviews(?:\/stats|\/groups)?|products(?:\/[^/]+\/reviews)?)\/?$/;
type CachedApiResponse = { status: number; headers: Array<[string, string]>; body: string };

async function apiFetch(ctx: CacheContext, request: Request, env: WorkerEnv): Promise<Response> {
  const url = new URL(request.url);
  if (request.method !== "GET" || !CACHED_API_PATH.test(url.pathname)) return worker.fetch(request, env);
  let uncached: Response | null = null;
  try {
    const stored = await versioned<CachedApiResponse | null>(ctx, `api:${url.pathname}${url.search}`, async () => {
      const response = await worker.fetch(request, env);
      if (response.status !== 200) {
        uncached = response;
        // A 503 (D1 failure) falls back to a recent stored body; anything else is passed through as it is.
        if (response.status >= 500) throw new Error("review_api_unavailable");
        return null;
      }
      const headers: Array<[string, string]> = [];
      response.headers.forEach((value, name) => headers.push([name, value]));
      return { status: response.status, headers, body: await response.text() };
    }, { cacheable: (value) => value !== null });
    if (stored) return new Response(stored.body, { status: stored.status, headers: stored.headers });
  } catch { /* fall through to the uncached response */ }
  return uncached ?? worker.fetch(request, env);
}

type ReviewFallbackRow = {
  source_check?: { status: string; label: string; short: string; url: string | null } | null;
  product_name?: string | null;
  dog_breed?: string | null;
  dog_size?: string | null;
  coat_type?: string | null;
  needs?: string | null;
  summary?: string | null;
  source_type?: string | null;
  source_url?: string | null;
};

type ReviewFallbackPayload = {
  count?: number;
  reviews?: ReviewFallbackRow[];
};

type ReviewStatsFallbackPayload = {
  count?: number;
  product_count?: number;
  coverage?: { breed?: number; size?: number; coat?: number };
  products?: Array<{ product_name?: string | null; count?: number }>;
  facets?: Array<{ kind?: string | null; value?: string | null; count?: number }>;
};

function escapeHtml(value: unknown) {
  return String(value ?? "")
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;")
    .replaceAll("'", "&#039;");
}

function searchApiParams(request: Request, includeLimit = false) {
  const pageUrl = new URL(request.url);
  const params = new URLSearchParams();
  const category = pageUrl.searchParams.get("category");
  if (category) params.set("category", category);
  for (const key of ["size", "coat", "q", "breed", "trait", "product"]) {
    const value = pageUrl.searchParams.get(key);
    if (value) params.set(key, value);
  }
  if (includeLimit) params.set("limit", "6");
  return params;
}

async function readReviewSearchFallback(request: Request, env: WorkerEnv, ctx: CacheContext): Promise<ReviewFallbackPayload | null> {
  try {
    const pageUrl = new URL(request.url);
    const params = searchApiParams(request, true);
    const apiRequest = new Request(new URL(`/api/reviews?${params.toString()}`, pageUrl.origin), {
      headers: { accept: "application/json" },
    });
    const apiResponse = await apiFetch(ctx, apiRequest, env);
    if (!apiResponse.ok) return null;
    const payload = await apiResponse.json() as ReviewFallbackPayload;
    if (!Number.isFinite(payload.count) || !Array.isArray(payload.reviews)) return null;
    return payload;
  } catch {
    return null;
  }
}

function renderReviewSource(row: ReviewFallbackRow) {
  // Site-internal sources were stored as "/pet-dryer.html"; link to the canonical extensionless URL, not a 301.
  const url = (row.source_check?.url || row.source_url || "").replace(/^(\/[a-z0-9-]+)\.html(?=$|[?#])/i, "$1");
  if (!/^https?:\/\//i.test(url) && !url.startsWith("/")) return "";
  const articleInfo = sourceKindOf(row);
  const label = isArticleKind(articleInfo.kind) ? articleInfo.linkLabel : row.source_check?.url ? "確認できた投稿のあるページを見る ↗" : "確認元（レビュー一覧）を見る ↗";
  const attrs = /^https?:\/\//i.test(url) ? ' target="_blank" rel="noopener noreferrer nofollow"' : "";
  return '<div class="source"><a href="' + escapeHtml(url) + '"' + attrs + '>' + label + '</a></div>';
}

function renderReviewFallbackCard(row: ReviewFallbackRow) {
  const breed = row.dog_breed?.trim() || "犬種情報なし";
  const articleInfo = sourceKindOf(row);
  const kind = isArticleKind(articleInfo.kind) ? `<div class="kind">${escapeHtml(articleInfo.label)}</div>` : "";
  return `<article class="card" data-static-review-card>
<div class="product">${escapeHtml(row.product_name || "犬用品")}</div>
<div class="dog">${escapeHtml(breed)}</div>
${kind}<div class="summary">${escapeHtml(row.summary || "")}</div>
${row.source_check ? `<div class="check check-${escapeHtml(row.source_check.status)}">${escapeHtml(row.source_check.label)}</div>` : ""}
${renderReviewSource(row)}
</article>`;
}

async function integrateReviewSearchFallback(request: Request, html: string, env: WorkerEnv, ctx: CacheContext) {
  const pathname = new URL(request.url).pathname.replace(/\.html$/, "");
  if (pathname !== "/review-search") return html;

  const payload = await readReviewSearchFallback(request, env, ctx);
  if (!payload) return html;

  const count = Number(payload.count) || 0;
  const cards = payload.reviews?.slice(0, 6).map(renderReviewFallbackCard).join("\n") || "";
  const status = `<div class="status" id="status" aria-live="polite" data-static-review-status><strong>${count}件</strong> 条件一致</div>`;
  const list = cards
    ? `<div class="list" id="list" data-static-review-fallback>${cards}</div>`
    : '<div class="list" id="list" data-static-review-fallback><div class="empty">この条件に合う体験はありません。条件を少し広げてみてください。</div></div>';

  html = html.replace(
    /<div class="status" id="status" aria-live="polite">[\s\S]*?<\/div>/,
    status,
  );
  html = html.replace('<div class="list" id="list"></div>', list);
  return html;
}

async function readReviewStatsFallback(request: Request, env: WorkerEnv, ctx: CacheContext): Promise<ReviewStatsFallbackPayload | null> {
  try {
    const pageUrl = new URL(request.url);
    const params = new URLSearchParams();
    for (const key of ["category", "size", "coat", "trait"]) {
      const value = pageUrl.searchParams.get(key);
      if (value) params.set(key, value);
    }
    const apiRequest = new Request(new URL(`/api/reviews/stats?${params.toString()}`, pageUrl.origin), {
      headers: { accept: "application/json" },
    });
    const apiResponse = await apiFetch(ctx, apiRequest, env);
    if (!apiResponse.ok) return null;
    const payload = await apiResponse.json() as ReviewStatsFallbackPayload;
    if (!Number.isFinite(payload.count) || !Number.isFinite(payload.product_count)) return null;
    return payload;
  } catch {
    return null;
  }
}

async function integrateReviewInsightsFallback(request: Request, html: string, env: WorkerEnv, ctx: CacheContext) {
  const pathname = new URL(request.url).pathname.replace(/\.html$/, "");
  if (pathname !== "/review-insights") return html;

  const payload = await readReviewStatsFallback(request, env, ctx);
  if (!payload) return html;

  const count = Number(payload.count) || 0;
  const productCount = Number(payload.product_count) || 0;
  const coverage = payload.coverage || {};
  const pct = (value: number | undefined) => count > 0 ? `${Math.round((Number(value) || 0) / count * 100)}%` : "0%";
  const products = (payload.products || []).slice(0, 5).map((product) =>
    `<div class="product-item" data-static-insight-product><b>${escapeHtml(product.product_name || "犬用品")}</b><span>${Number(product.count) || 0}件の体験を収録</span></div>`
  ).join("");
  const facetCount = (kind: string, value: string) => Number((payload.facets || []).find((f) => f.kind === kind && f.value === value)?.count || 0);
  const rowHtml = (kind: string, values: Array<[string,string]>) => values
    .map(([value,label]) => [label,facetCount(kind,value)] as const)
    .filter(([,n]) => n > 0)
    .map(([label,n]) => '<div><div class="row"><span>' + label + '</span><b>' + n + '件</b></div><div class="bar"><div class="fill" style="width:' + Math.round(n / Math.max(1,count) * 100) + '%"></div></div></div>')
    .join("");
  const sizeRows = rowHtml("size", [["small","小型"],["medium","中型"],["large","大型"]]);
  const coatRows = rowHtml("coat", [["short","短毛"],["long","長毛"],["double","ダブルコート"],["curly","巻毛"]]);
  const traitRows = rowHtml("trait", [["scared","怖がり"],["puppy","子犬"],["senior","シニア"],["speed","時短"],["handsfree","ハンズフリー"],["shedding","抜け毛"],["mat","毛玉"],["multi","多頭"],["skin","皮膚配慮"],["quiet","静音"]]);

  html = html
    .replace('<b id="total">…</b>', `<b id="total">${count}</b>`)
    .replace('<b id="products">…</b>', `<b id="products">${productCount}</b>`)
    .replace('<div class="summary" id="summary">読み込み中…</div>', `<div class="summary" id="summary" data-static-review-summary><strong>${count}件</strong> の公開体験を集計</div>`)
    .replace('<div class="product-list" id="topProducts"></div>', `<div class="product-list" id="topProducts">${products}</div>`)
    .replace('<b id="breedCov">…</b>', `<b id="breedCov">${pct(coverage.breed)}</b>`)
    .replace('<b id="sizeCov">…</b>', `<b id="sizeCov">${pct(coverage.size)}</b>`)
    .replace('<b id="coatCov">…</b>', `<b id="coatCov">${pct(coverage.coat)}</b>`)
    .replace('<div class="rows" id="sizes"></div>', '<div class="rows" id="sizes" data-static-insight-facets>' + sizeRows + '</div>')
    .replace('<div class="rows" id="coats"></div>', '<div class="rows" id="coats" data-static-insight-facets>' + coatRows + '</div>')
    .replace('<div class="rows" id="needs"></div>', '<div class="rows" id="needs" data-static-insight-facets>' + traitRows + '</div>');

  return html;
}

type ReviewGroupFallback = {
  product_id?: string | null;
  product_name?: string | null;
  category?: string | null;
  count?: number;
  reviews?: ReviewFallbackRow[];
};

type ReviewGroupsFallbackPayload = {
  count?: number;
  product_count?: number;
  category_count?: number;
  groups?: ReviewGroupFallback[];
};

const CATEGORY_LABELS: Record<string,string> = {
  "pet-dryer":"ペットドライヤー","auto-feeder":"自動給餌器","dog-clipper":"犬用バリカン",
  "brush-slicker":"スリッカーブラシ","brush-pin":"ピンブラシ","brush-undercoat":"アンダーコート用ブラシ","brush-comb":"犬用コーム",
  "nail-grinder":"電動爪やすり","nail-clipper":"犬用爪切り","dog-shampoo":"犬用シャンプー","dog-conditioner":"犬用コンディショナー",
  "dog-toothbrush":"犬用歯ブラシ","dog-toothpaste":"歯磨きジェル・歯磨き粉","dog-dental-chew":"犬用デンタルガム","dog-ear-cleaner":"犬用イヤークリーナー",
  "dog-harness":"犬用ハーネス","dog-lead":"犬用リード","dog-toy":"犬用おもちゃ","dog-winter-wear":"犬の冬服","dog-step":"犬用ステップ・スロープ","dog-carry-bag":"犬用キャリーバッグ・スリング","dog-collar":"犬用首輪","dog-circle":"犬用サークル・ケージ","dog-crate":"犬用クレート","dog-pet-sheet":"犬用ペットシーツ","dog-toilet-tray":"犬用トイレトレー","dog-drive":"犬用ドライブボックス・シート","dog-manner-wear":"犬のマナーベルト・マナーパンツ","dog-id-tag":"犬の迷子札・ネームタグ","dog-pet-cart":"犬のペットカート","dog-food-bowl":"犬のフードボウル・食器台","dog-nosework":"ノーズワークマット","dog-pill-treat":"犬の投薬補助おやつ","dog-eye-care":"犬の目もとケアローション","dog-body-wipes":"犬の体拭きシート","dog-dry-shampoo":"水のいらないシャンプー","dog-muzzle":"犬用マズル（口輪）","dog-water-bottle":"犬の携帯給水ボトル","dog-food-stocker":"犬のフードストッカー（保存容器）","dog-night-light":"犬の夜の散歩ライト","dog-slow-feeder":"早食い防止フードボウル","dog-floor-slip":"床の滑り止め","dog-waterer":"犬の給水器","dog-paw-care":"犬の肉球ケア","dog-walk-manner":"散歩のマナー用品","dog-shoes":"犬の靴・靴下","dog-winter-bed":"冬の寝床・あったかベッド","dog-raincoat":"犬のレインコート","dog-elizabeth-collar":"犬のエリザベスカラー・術後服","dog-towel":"犬の吸水タオル",
};

async function readReviewGroupsFallback(request: Request, env: WorkerEnv, ctx: CacheContext, params: URLSearchParams): Promise<ReviewGroupsFallbackPayload | null> {
  try {
    const pageUrl = new URL(request.url);
    const apiUrl = new URL("/api/reviews/groups?" + params.toString(), pageUrl.origin);
    const apiResponse = await apiFetch(ctx, new Request(apiUrl, { headers: { accept: "application/json" } }), env);
    if (!apiResponse.ok) return null;
    const payload = await apiResponse.json() as ReviewGroupsFallbackPayload;
    if (!Number.isFinite(payload.count) || !Array.isArray(payload.groups)) return null;
    return payload;
  } catch { return null; }
}

function articleShortTag(row: { source_type?: string | null; source_url?: string | null }) {
  const info = sourceKindOf(row);
  return isArticleKind(info.kind) ? "［" + escapeHtml(info.short) + "］" : "";
}

function renderGroupReviewSamples(group: ReviewGroupFallback) {
  return (group.reviews || []).slice(0, 2).map((review) =>
    '<div class="excerpt">' + articleShortTag(review) + escapeHtml(review.summary || "") + (review.source_check ? "［" + escapeHtml(review.source_check.short) + "］" : "") + "</div>"
  ).join("");
}

async function integrateDogSizeFallback(request: Request, html: string, env: WorkerEnv, ctx: CacheContext) {
  const url = new URL(request.url);
  if (url.pathname.replace(/\.html$/, "") !== "/dog-size") return html;
  const requested = url.searchParams.get("size") || "small";
  const size = ["small","medium","large"].includes(requested) ? requested : "small";
  const params = new URLSearchParams({size,limit:"4",offset:"0"});
  const payload = await readReviewGroupsFallback(request, env, ctx, params);
  if (!payload) return html;
  const sizeLabels: Record<string,string> = {small:"小型犬",medium:"中型犬",large:"大型犬"};
  const sizeImages: Record<string,string> = {small:"/small-dogw.PNG",medium:"/medium-dogw.PNG",large:"/large-dog.PNG"};
  const label = sizeLabels[size];
  const summary = '<div id="summary" class="summary" data-static-size-summary><img id="summaryDog" src="' + sizeImages[size] + '" alt="' + label + '"><div class="summary-text"><b>' + label + "で体験が見つかった商品 " + (Number(payload.product_count) || 0) + '件</b><span>全カテゴリ横断・該当体験 ' + (Number(payload.count) || 0) + "件</span></div></div>";
  const cards = (payload.groups || []).slice(0,4).map((group) => {
    const category = group.category || "";
    const breedText = [...new Set((group.reviews || []).map((r) => r.dog_breed).filter(Boolean))].slice(0,4).join("・") || label;
    return '<article class="card" data-static-size-card><span class="category">' + escapeHtml(CATEGORY_LABELS[category] || category) + '</span><h2>' + escapeHtml(group.product_name || "犬用品") + '</h2><div class="meta">' + (Number(group.count) || 0) + "件の" + label + "体験 ・ " + escapeHtml(breedText) + "</div>" + renderGroupReviewSamples(group) + '<div class="actions"><a class="action article" href="/review-search?category=' + encodeURIComponent(category) + "&size=" + encodeURIComponent(size) + '">この条件の体験を見る</a></div></article>';
  }).join("");
  const list = '<div id="cards" class="cards" data-static-size-fallback>' + (cards || '<article class="card">このサイズの公開体験は条件検索から確認できます。</article>') + "</div>";
  html = html.replace(/<div id="summary" class="summary">[\s\S]*?<\/div><\/div><div id="cards"/, summary + '<div id="cards"');
  html = html.replace(/<div id="cards" class="cards">[\s\S]*?<\/div><button id="more"/, list + '<button id="more"');
  return html;
}

async function integrateBreedFallback(request: Request, html: string, env: WorkerEnv, ctx: CacheContext) {
  if (new URL(request.url).pathname.replace(/\.html$/, "") !== "/breed-toy-poodle") return html;
  const payload = await readReviewGroupsFallback(request, env, ctx, new URLSearchParams({breed:"トイプードル",limit:"6",offset:"0"}));
  if (!payload) return html;
  const cards = (payload.groups || []).slice(0,6).map((group) => {
    const category = group.category || "";
    const samples = (group.reviews || []).slice(0,2).map((review) => '<div class="experience">' + escapeHtml(review.dog_breed || "犬種情報なし") + "｜" + articleShortTag(review) + escapeHtml(review.summary || "") + (review.source_check ? "［" + escapeHtml(review.source_check.short) + "］" : "") + "</div>").join("");
    return '<article class="category" data-static-breed-card><div class="category-head"><h3>' + escapeHtml(group.product_name || "犬用品") + '</h3><span class="category-count">' + (Number(group.count) || 0) + '件</span></div><span class="category-count">' + escapeHtml(CATEGORY_LABELS[category] || category) + "</span>" + samples + '<a class="article-link" href="/review-search?category=' + encodeURIComponent(category) + "&breed=" + encodeURIComponent("トイプードル") + '">この条件の体験を見る →</a></article>';
  }).join("");
  html = html.replace('<b id="reviewCount">…</b>', '<b id="reviewCount" data-static-breed-count>' + (Number(payload.count) || 0) + "</b>");
  html = html.replace('<b id="categoryCount">…</b>', '<b id="categoryCount" data-static-breed-count>' + (Number(payload.category_count) || 0) + "</b>");
  html = html.replace(/<div id="results" class="category-grid">[\s\S]*?<\/div><button id="breedMore"/, '<div id="results" class="category-grid" data-static-breed-fallback>' + (cards || '<div class="loading">トイプードルと明記された体験は条件検索から確認できます。</div>') + '</div><button id="breedMore"');
  return html;
}
function integrateEarCleaner(request: Request, html: string) {
  const pathname = new URL(request.url).pathname.replace(/\.html$/, "");

  if (pathname === "/" || pathname === "/index") {
    html = html.replace(
      '<div class="article-badge">犬用デンタルガム</div>\n<h3>犬用歯磨きジェル・歯磨き粉6商品を公開体験で比較</h3>',
      '<div class="article-badge">犬用デンタルガム</div>\n<h3>犬用デンタルガム6商品を公開体験で比較</h3>',
    );
    if (!html.includes('href="dog-ear-cleaner"')) {
      html = html.replace('<div class="article-grid">', `<div class="article-grid">\n${EAR_HOME_CARD}`);
    }
    if (!html.includes("data-inu-website-schema")) {
      html = html.replace("</head>", `${WEBSITE_SCHEMA}\n</head>`);
    }
  }

  if (pathname === "/review-search" || pathname === "/review-insights") {
    if (!html.includes('value="dog-ear-cleaner"')) {
      html = html.replace(
        '<option value="dog-dental-chew">犬用デンタルガム</option>',
        '<option value="dog-dental-chew">犬用デンタルガム</option><option value="dog-ear-cleaner">犬用イヤークリーナー</option>',
      );
    }
  }

  if (pathname === "/dog-size") {
    if (!html.includes('data-cat="dog-ear-cleaner"')) {
      html = html.replace(
        '<button class="cat" data-cat="dog-dental-chew">デンタルガム</button>',
        '<button class="cat" data-cat="dog-dental-chew">デンタルガム</button><button class="cat" data-cat="dog-ear-cleaner">イヤークリーナー</button>',
      );
    }
    if (!html.includes("'dog-ear-cleaner':'犬用イヤークリーナー'")) {
      html = html.replace(
        "'dog-dental-chew':'犬用デンタルガム'",
        "'dog-dental-chew':'犬用デンタルガム','dog-ear-cleaner':'犬用イヤークリーナー'",
      );
    }
    if (!html.includes("'dog-ear-cleaner':'/dog-ear-cleaner'")) {
      html = html.replace(
        "'dog-dental-chew':'/dog-dental-chew'",
        "'dog-dental-chew':'/dog-dental-chew','dog-ear-cleaner':'/dog-ear-cleaner'",
      );
    }
  }

  return html;
}

function integrateInternalLinks(request: Request, html: string) {
  if (html.includes("data-inu-related-guides")) return html;
  const pathname = new URL(request.url).pathname.replace(/\.html$/, "");
  const config = RELATED_GUIDES[pathname];
  if (!config) return html;

  const links = config.links.filter(
    ({ href }) => !html.includes(`href="${href}"`) && !html.includes(`href='${href}'`),
  );
  if (!links.length) return html;

  const cards = links
    .map(
      ({ href, label, note }) => `<a href="${href}" style="display:block;background:#fff;border:1px solid #eee3d8;border-radius:14px;padding:13px 14px;text-decoration:none;color:#3a312b">
<strong style="display:block;font-size:12px;line-height:1.5;margin-bottom:4px">${label}</strong>
<span style="display:block;font-size:10px;line-height:1.65;color:#766b63">${note}</span>
<span style="display:block;margin-top:7px;font-size:9px;font-weight:850;color:#d97828">詳しく見る →</span>
</a>`,
    )
    .join("\n");

  const section = `<section data-inu-related-guides aria-label="関連ガイド" style="margin:34px 0 28px">
<div style="font-size:10px;font-weight:900;letter-spacing:.08em;color:#d97828">RELATED GUIDES</div>
<h2 style="font-size:20px;line-height:1.5;margin:5px 0 11px;color:#3a312b">${config.title}</h2>
<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(210px,1fr));gap:9px">${cards}</div>
</section>`;

  if (html.includes("</main>")) return html.replace("</main>", `${section}\n</main>`);
  return html.replace("</body>", `${section}\n</body>`);
}

// FAQPage structured data built only from the FAQ that is visible on the page (no extra Q&A).
const FAQ_SCHEMA_PAGES = new Set(["/brush-pin", "/brush-slicker", "/brush-undercoat", "/brush-comb"]);

function plainText(fragment: string) {
  return fragment
    .replace(/<[^>]+>/g, "")
    .replaceAll("&nbsp;", " ")
    .replaceAll("&lt;", "<")
    .replaceAll("&gt;", ">")
    .replaceAll("&quot;", '"')
    .replaceAll("&#039;", "'")
    .replaceAll("&amp;", "&")
    .replace(/\s+/g, " ")
    .trim();
}

function integrateFaqSchema(request: Request, html: string) {
  const pathname = new URL(request.url).pathname.replace(/\.html$/, "");
  if (!FAQ_SCHEMA_PAGES.has(pathname) || html.includes("data-inu-faq-schema")) return html;
  const items = [...html.matchAll(/<details class="faq-item"><summary>([\s\S]*?)<\/summary><div class="faq-answer">([\s\S]*?)<\/div><\/details>/g)]
    .map(([, question, answer]) => ({ question: plainText(question), answer: plainText(answer) }))
    .filter(({ question, answer }) => question && answer);
  if (!items.length) return html;
  const schema = {
    "@context": "https://schema.org",
    "@type": "FAQPage",
    mainEntity: items.map(({ question, answer }) => ({
      "@type": "Question",
      name: question,
      acceptedAnswer: { "@type": "Answer", text: answer },
    })),
  };
  const json = JSON.stringify(schema).replaceAll("<", "\\u003c");
  return html.replace("</head>", `<script type="application/ld+json" data-inu-faq-schema>${json}</script>\n</head>`);
}

function integrateFavicons(html: string) {
  const faviconPattern = /<link\b[^>]*rel=["'][^"']*(?:icon|manifest)[^"']*["'][^>]*>\s*/gi;
  html = html.replace(faviconPattern, "");
  if (html.includes("</head>")) {
    return html.replace("</head>", `${FAVICON_LINKS}\n</head>`);
  }
  return html;
}

function integrateSeoTitle(request: Request, html: string) {
  const pathname = new URL(request.url).pathname.replace(/\.html$/, "");
  const title = SEO_TITLES[pathname];
  if (!title) return html;
  if (/<title>[\s\S]*?<\/title>/i.test(html)) {
    return html.replace(/<title>[\s\S]*?<\/title>/i, `<title>${title}</title>`);
  }
  return html.replace("</head>", `<title>${title}</title>\n</head>`);
}

function integrateSeoDescription(request: Request, html: string) {
  const pathname = new URL(request.url).pathname.replace(/\.html$/, "");
  const description = SEO_DESCRIPTIONS[pathname];
  if (!description) return html;
  const escaped = description.replaceAll("&", "&amp;").replaceAll('"', "&quot;");
  const tag = `<meta name="description" content="${escaped}">`;
  const metaPattern = /<meta\b(?=[^>]*\bname=["']description["'])[^>]*>/i;
  if (metaPattern.test(html)) return html.replace(metaPattern, tag);
  return html.replace("</head>", `${tag}\n</head>`);
}

function htmlResponse(response: Response, html: string) {
  const headers = new Headers(response.headers);
  headers.delete("content-length");
  headers.delete("etag");
  headers.set("cache-control", "no-store");
  return new Response(html, {
    status: response.status,
    statusText: response.statusText,
    headers,
  });
}


// Product-by-product overview rendered into the HTML, so crawlers (and visitors without JavaScript) see
// the same substance that the interactive "商品別" list loads later. Computed from existing rows only.
// Cached against the data version and the deployed Worker version (d1-cache.ts), so neither new rows nor new wording wait for a manual cache bump.
async function integrateProductProfiles(request: Request, html: string, ctx: CacheContext) {
  if (html.includes("data-inu-profiles")) return html;
  // The page itself says which category its product list belongs to (page paths such as /dog-nail-grinder differ from category ids).
  // /pet-dryer has its own product picker (#db-review-browser); the other categories use the shared data-db-review-browser block.
  const shared = html.match(/data-db-review-browser data-category="([a-z0-9-]+)"/);
  const pathname = new URL(request.url).pathname.replace(/\.html$/, "");
  const category = shared?.[1] ?? (pathname === "/pet-dryer" && html.includes('id="db-review-browser"') ? "pet-dryer" : "");
  if (!PROFILE_CATEGORIES.has(category)) return html;
  const start = shared ? shared.index! : html.indexOf('id="db-review-browser"');
  const end = html.indexOf("</section>", start);
  if (start === -1 || end === -1) return html;
  try {
    const fragment = await versioned(ctx, `profiles:${category}`, async () =>
      renderProfilesHtml(CATEGORY_LABELS[category] || category, await loadCategoryProfiles(ctx.db, category), category));
    if (!fragment) return html;
    const insertAt = end + "</section>".length;
    return html.slice(0, insertAt) + "\n" + fragment + html.slice(insertAt);
  } catch {
    return html;
  }
}

const SOURCE_BREAKDOWN_PAGES = new Set(["/about", "/editorial-policy", "/review-search"]);

async function integrateSourceBreakdown(request: Request, html: string, ctx: CacheContext) {
  const pathname = new URL(request.url).pathname.replace(/\.html$/, "");
  if (!SOURCE_BREAKDOWN_PAGES.has(pathname) || html.includes("data-inu-source-breakdown") || !html.includes("</main>")) return html;
  try {
    const data = (await readSiteSummary(ctx))?.breakdown;
    const fragment = data ? renderSourceBreakdownHtml(data) : "";
    return fragment ? html.replace("</main>", `${fragment}\n</main>`) : html;
  } catch {
    return html;
  }
}


// Headline totals (e.g. 1595件) include rows that re-organise this site's own articles. Say so right under the headline.
const COUNT_NOTE_PAGES = new Set(["/", "/index", "/review-search", "/dog-size", "/review-insights"]);

async function integrateCountNote(request: Request, html: string, ctx: CacheContext) {
  const pathname = new URL(request.url).pathname.replace(/\.html$/, "");
  if (!COUNT_NOTE_PAGES.has(pathname) || html.includes("data-inu-count-note") || !html.includes("</h1>")) return html;
  try {
    const fragment = await (async () => {
      const data = (await readSiteSummary(ctx))?.breakdown;
      if (!data || (!data.article && !data.externalArticle)) return "";
      const externalPart = data.externalArticle ? `外部の記事（個人ブログ・ブランドや販売元のサイト）の要約が${data.externalArticle}件、` : "";
      const externalNote = data.externalArticle ? "外部の記事は飼い主の購入レビューではなく、" : "";
      return `<p data-inu-count-note style="font-size:13px;line-height:1.7;margin:10px 0 0;opacity:.9">件数の内訳：他サイトに公開されたレビュー等の要約が${data.external}件、${externalPart}サイト内の記事を再整理したものが${data.article}件（合計${data.total}件）です。${externalNote}サイト内記事の再整理は他サイトの体験ではないため、体験の横に印を付けています。<a href="/editorial-policy" style="color:inherit;text-decoration:underline">くわしく</a></p>`;
    })();
    return fragment ? html.replace("</h1>", `</h1>\n${fragment}`) : html;
  } catch {
    return html;
  }
}

// JSON endpoints stay fetchable (the pages load them with JavaScript) but must not be indexed as pages.
function markApiNoindex(request: Request, response: Response) {
  if (!new URL(request.url).pathname.startsWith("/api/")) return response;
  const headers = new Headers(response.headers);
  headers.set("X-Robots-Tag", "noindex");
  return new Response(response.body, { status: response.status, statusText: response.statusText, headers });
}

export default {
  async fetch(request: Request, env: WorkerEnv): Promise<Response> {
    const ctx = createCacheContext(request, env);
    const response = markApiNoindex(request, await apiFetch(ctx, request, env));
    if (request.method !== "GET" || !response.ok) return response;
    const contentType = response.headers.get("content-type") ?? "";
    if (!contentType.includes("text/html")) return response;

    let html = integrateEarCleaner(request, await response.text());
    html = integrateInternalLinks(request, html);
    html = integrateFaqSchema(request, html);
    html = integrateFavicons(html);
    html = integrateSeoTitle(request, html);
    html = integrateSeoDescription(request, html);
    if (needsLiveCounts(html)) {
      const liveCounts = await readLiveCounts(ctx);
      html = liveCounts ? applyLiveCounts(html, liveCounts) : neutralizeStaleCounts(html);
    }
    html = await integrateReviewSearchFallback(request, html, env, ctx);
    html = await integrateReviewInsightsFallback(request, html, env, ctx);
    html = await integrateDogSizeFallback(request, html, env, ctx);
    html = await integrateBreedFallback(request, html, env, ctx);
    html = await integrateProductProfiles(request, html, ctx);
    html = await integrateSourceBreakdown(request, html, ctx);
    html = await integrateCountNote(request, html, ctx);
    return htmlResponse(response, html);
  },
};