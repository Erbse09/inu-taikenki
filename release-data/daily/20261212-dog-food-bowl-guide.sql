-- 毎日小記事（2026-12-12）：犬のフードボウル・食器台（/dog-food-bowl-guide）
-- 変更理由：小記事「犬のフードボウル・食器台の選び方」の商品5件と、楽天市場の公開購入者レビュー22件の要約を追加する（追加のみ）。新カテゴリ dog-food-bowl。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目（PET FUN 全755件、7Life 全196件、IAM NATURAL 全15件、kamiina 全1,406件、Petbamu 全306件）。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁。「購入者さん」は 482b8f69）。
-- 犬の判定：本文に犬・愛犬・犬種名などがある投稿だけ（犬の記載がない投稿・猫だけの投稿・店の返信からしか犬と分からない投稿・本文が途中で切れて見える投稿・使用前の到着報告だけの投稿は除外）。
-- 想定追加件数：products 5 / reviews 22 / review_sources 22。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：候補23件を別のURL表記（並び順を変えたページ等）や2回目の読み取りで、投稿日・星・表示名・注文日・要点を照合。星の数を確認しきれなかった1件（kamiina・チワワ2.4kg）は除外し、一致した22件だけ登録。同じ取得ツールを使うため、独立した手段ではない。
-- 注意：出典ページの投稿には「さらに表示」の表示があり、本文が最後まで取れているかは取得ツールの回答（文が完結している）に依存する。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。
-- 本番D1への適用：Cloudflare接続のD1クエリで、①商品5件 ②口コミ22件 ③出典22件の順に実行（INSERTのみ）。③は長い要約を再掲しないよう、reviews.id>3216（適用前の最大ID）かつ同一商品・要約の先頭一致で口コミと結び付けた（結果はこのファイルの結び付けと同じ。適用後、新口コミ22件すべてに出典がちょうど1件）。
-- 適用前後：reviews 3,166（最大ID 3216）→3,188（3238）、products 249→254、review_sources 1,571→1,593。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('petfun-adjustable-food-bowl-stand', 'PET FUN 高さ調節フードボウル（陶器ボウル＋木製スタンド・脚の長さ違い付き）', 'dog-food-bowl', 'https://www.amazon.co.jp/s?k=PETFUN+%E3%83%95%E3%83%BC%E3%83%89%E3%83%9C%E3%82%A6%E3%83%AB+%E9%A3%9F%E5%99%A8%E5%8F%B0+%E9%AB%98%E3%81%95%E8%AA%BF%E7%AF%80+%E6%9C%A8%E8%A3%BD+%E9%99%B6%E5%99%A8+%E7%8A%AC&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('7life-lift-food-bowl-stand-double', '7Life 昇降式フードボウルスタンド ダブル（早食い防止・高さ調節）', 'dog-food-bowl', 'https://www.amazon.co.jp/s?k=%E6%98%87%E9%99%8D%E5%BC%8F+%E3%83%95%E3%83%BC%E3%83%89%E3%83%9C%E3%82%A6%E3%83%AB+%E3%82%B9%E3%82%BF%E3%83%B3%E3%83%89+%E7%8A%AC+%E9%A3%9F%E5%99%A8%E5%8F%B0+%E6%97%A9%E9%A3%9F%E3%81%84%E9%98%B2%E6%AD%A2+%E9%AB%98%E3%81%95%E8%AA%BF%E7%AF%80+%E3%83%80%E3%83%96%E3%83%AB&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('iam-natural-table-food-bowl', 'IAM NATURAL テーブル付きフードボウル（陶器ボウル・高さのあるスタンド）', 'dog-food-bowl', 'https://www.amazon.co.jp/s?k=%E3%83%86%E3%83%BC%E3%83%96%E3%83%AB%E4%BB%98%E3%81%8D%E3%83%95%E3%83%BC%E3%83%89%E3%83%9C%E3%82%A6%E3%83%AB+%E7%8A%AC+%E7%8C%AB+%E9%AB%98%E3%81%95+%E3%82%B9%E3%82%BF%E3%83%B3%E3%83%89+%E9%99%B6%E5%99%A8+IAM+NATURAL&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('kamiina-tilted-ceramic-food-bowl', 'kamiina 傾斜付き陶器フードボウル（ハイ／ロータイプ・犬猫兼用）', 'dog-food-bowl', 'https://www.amazon.co.jp/s?k=kamiina+%E3%83%95%E3%83%BC%E3%83%89%E3%83%9C%E3%82%A6%E3%83%AB+%E5%82%BE%E6%96%9C+%E9%99%B6%E5%99%A8+%E7%8A%AC+%E7%8C%AB+%E9%A3%9F%E5%99%A8+%E3%83%8F%E3%82%A4%E3%82%BF%E3%82%A4%E3%83%97&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('petbamu-tilted-ceramic-food-bowl', 'Petbamu 脚付き傾斜陶器フードボウル（釉薬ムラ完全保証）', 'dog-food-bowl', 'https://www.amazon.co.jp/s?k=Petbamu+%E7%8C%AB+%E9%A3%9F%E5%99%A8+%E7%8A%AC+%E9%A4%8C%E7%9A%BF+%E3%83%95%E3%83%BC%E3%83%89%E3%83%9C%E3%82%A6%E3%83%AB+%E8%84%9A%E4%BB%98%E3%81%8D+%E5%82%BE%E6%96%9C+%E9%99%B6%E5%99%A8&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('petfun-adjustable-food-bowl-stand','柴犬',NULL,NULL,'senior','シニアの柴犬（16歳）用。いろいろな皿を試しても食べにくそうだったが、この器は大きさと深さが合い、自分で食べられるようになったという。やや低めなので、これまでのフード台の上に載せて高さを足して使うそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/'),
('petfun-adjustable-food-bowl-stand','フレンチブルドッグ',NULL,NULL,NULL,'フレンチブルドッグ（1歳）に使用。食べるときに少しこぼれることがあり、スタンドが動いてしまうので、脚に滑り止めが付くとよい、という意見。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/'),
('petfun-adjustable-food-bowl-stand','ポメラニアン',NULL,NULL,NULL,'5歳のポメラニアンのために買い替えた。床に置くより高い位置のほうが腰にやさしいと聞いたのがきっかけ。高さを調節できる点と食洗機に使える点、ラベンダー色が気に入っていて、人にもすすめたいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/'),
('petfun-adjustable-food-bowl-stand','チワワ','small',NULL,'multi','チワワ2匹の食事用。環境の変化が苦手な2匹だったが、すぐに食べ始めたという。脚は低いものを選び、電子レンジと食洗機に使えるところも好印象だったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/'),
('petfun-adjustable-food-bowl-stand','トイプードル、ヨークシャーテリア','small',NULL,'multi','トイプードル（5kg弱）とヨーキー（7kg弱）の2匹で使っている。器と台が分かれていて洗いやすい。ただ、長い脚を付けても少し低めに感じるそうで、もっと高い脚の選択肢や、台だけの買い足しができるとよいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/'),
('petfun-adjustable-food-bowl-stand','チワワ',NULL,NULL,NULL,'チワワ用にミニサイズを選んだ。やや大きめだが余裕があり、首も楽そうに食べているように見える。器が重く、割れにくい素材ならもっとよい、という理由で星1つ分を減点した。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/'),
('7life-lift-food-bowl-stand-double','豆柴',NULL,NULL,NULL,'1歳半の豆柴に使用。水のこぼれがなくなり、早食いも落ち着いた。ただ、豆柴には全体にやや大きめ、という感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/'),
('7life-lift-food-bowl-stand-double',NULL,'large',NULL,'puppy','生後6か月・27kgの超大型犬に使用。早食い対策としては効き、食事にかかる時間が倍近くになった。溝が深いので、小型犬や鼻の短い犬には向かないと見ている。水入れの水はねを防ぐ効果は薄く、説明書が英語で、脚の高さ調整にも苦労した。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/'),
('7life-lift-food-bowl-stand-double','アメリカンコッカー',NULL,NULL,NULL,'アメリカンコッカーに使用。それまでの早食い防止の皿では食べにくそうだったという。目の不自由な犬でも水を問題なく飲めた。説明書が英語だった点は残念だが、全体の満足度は高い。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/'),
('7life-lift-food-bowl-stand-double',NULL,NULL,NULL,NULL,'噛まずに飲み込んでしまう犬が、慣れてからはゆっくり食べるようになった。ただ、食べ終わったあとに器の縁をかじってボロボロにしてしまい、2つ目を買うことになったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/'),
('7life-lift-food-bowl-stand-double','ラブラドール',NULL,NULL,'senior','8歳のラブラドールに使用。滑り止め付きの器でも押して動かしてしまうため、固定できて高さのある台を探していた。高さの調整や水はね防止の工夫に満足し、首や背骨への負担が減ったと飼い主は感じている。犬自身は、まだ早食いぎみのままの様子。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/'),
('7life-lift-food-bowl-stand-double','ゴールデンレトリバー',NULL,NULL,'puppy','ゴールデンレトリバー（5か月）に使用。やんちゃで水入れのプレートを叩いて倒してしまう。高さの調整と安定感はよいが、早食い防止の凹凸が深く、最後まで食べきれないとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/'),
('iam-natural-table-food-bowl','ミニチュアダックス',NULL,NULL,NULL,'Mダックスの飼い主。木製の台にカビが出たため、買い替えた。丸洗いできて手入れしやすく、満足しているという。付属の大きな皿は使っていない。軽いので、ロボット掃除機に動かされてしまうことがある。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/390310_10000438/1.1/'),
('iam-natural-table-food-bowl','ポメラニアン',NULL,NULL,'scared','ややぽっちゃりしたポメラニアン用。水をこぼしやすく、木製の箱型の台では掃除が大変だったため買い替えた。とても怖がりなので、新しい台に慣れるまでに時間がかかりそうとのこと。大きさや高さは合っていそうだと見ている（使い始め前の感想）。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/390310_10000438/1.1/'),
('iam-natural-table-food-bowl',NULL,NULL,NULL,NULL,'愛犬の誕生日に合わせて買った。軽くて拭いたり洗ったりしやすく、フードが飛び散りにくい作りもよいと感じている。見た目もおしゃれで気に入ったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/390310_10000438/1.1/'),
('iam-natural-table-food-bowl','ミニチュアダックス',NULL,NULL,NULL,'高さがちょうどよく、頭を下げずに食べられて楽そうだと感じた。梱包が大げさだったことと、ロゴが多い点が気になり、星を1つ減らしたが、そのほかはおおむね満足とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/390310_10000438/1.1/'),
('kamiina-tilted-ceramic-food-bowl',NULL,NULL,NULL,NULL,'神経質で、器が変わると食べないことがある犬だったが、届いてすぐ、いつもどおり完食した。手触りがよく洗いやすい。高さと傾きもちょうどよいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/416445_10000004/1.1/'),
('kamiina-tilted-ceramic-food-bowl',NULL,NULL,NULL,NULL,'体高のある愛犬のために、高さのある器を探して買った。新しいものを警戒するので、まずおやつを入れて慣らした。洗いやすく乾きも早い。一方で、体高が高い犬だと、ハイタイプでも頭が下がりぎみになる、と指摘している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/416445_10000004/1.1/'),
('kamiina-tilted-ceramic-food-bowl','シーズー',NULL,NULL,NULL,'マンチカン用に選んだモスグリーンが気に入り、シーズー用にもロータイプのベージュを買い足した（猫と犬の両方で使っている投稿）。パステルイエローのような色合いがかわいく、高さもちょうどよいと感じたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/416445_10000004/1.1/'),
('petbamu-tilted-ceramic-food-bowl','ポメ柴',NULL,NULL,NULL,'新しく迎えたポメ柴のために買った。高さがちょうどよく、白でシンプルなので、ほかの物とも合わせやすい。食べ終えるとすぐ寝転がっていた、という様子も書かれている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415044_10000009/1.1/m3-mf2-sort1/'),
('petbamu-tilted-ceramic-food-bowl','チワワ',NULL,NULL,NULL,'チワワ用にライトピンクを選んだ。写真どおりの色で、高さがあってしっかりしており、食事中に動かず、食べやすそうにしている様子。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415044_10000009/1.1/m3-mf2-sort1/'),
('petbamu-tilted-ceramic-food-bowl','ミニチュアダックス',NULL,NULL,'senior','食欲が落ちていた、まもなく17歳のミニチュアダックスが、高さと角度のあるこの器に替えてからは、立って食べて完食するようになったという。銀のスプーンで混ぜると器の表面に傷が付くため、改良してほしいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415044_10000009/1.1/m3-mf2-sort1/')
)
INSERT INTO reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.product_id,n.dog_breed,n.dog_size,n.coat_type,n.needs,n.summary,n.source_type,n.source_url
FROM new_reviews n
WHERE NOT EXISTS (
  SELECT 1 FROM reviews r
  WHERE r.product_id=n.product_id
    AND r.summary=n.summary
);

WITH new_sources(product_id,summary,source_type,source_url,source_platform,source_review_id) AS (
VALUES
('petfun-adjustable-food-bowl-stand','シニアの柴犬（16歳）用。いろいろな皿を試しても食べにくそうだったが、この器は大きさと深さが合い、自分で食べられるようになったという。やや低めなので、これまでのフード台の上に載せて高さを足して使うそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/','rakuten','415921_10000005:20260911:482b8f69:o20260905:s4'),
('petfun-adjustable-food-bowl-stand','フレンチブルドッグ（1歳）に使用。食べるときに少しこぼれることがあり、スタンドが動いてしまうので、脚に滑り止めが付くとよい、という意見。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/','rakuten','415921_10000005:20260820:e2345fd6:o20260818:s4'),
('petfun-adjustable-food-bowl-stand','5歳のポメラニアンのために買い替えた。床に置くより高い位置のほうが腰にやさしいと聞いたのがきっかけ。高さを調節できる点と食洗機に使える点、ラベンダー色が気に入っていて、人にもすすめたいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/','rakuten','415921_10000005:20260228:181e59aa:o20260220:s5'),
('petfun-adjustable-food-bowl-stand','チワワ2匹の食事用。環境の変化が苦手な2匹だったが、すぐに食べ始めたという。脚は低いものを選び、電子レンジと食洗機に使えるところも好印象だったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/','rakuten','415921_10000005:20260805:482b8f69:o20260801:s5'),
('petfun-adjustable-food-bowl-stand','トイプードル（5kg弱）とヨーキー（7kg弱）の2匹で使っている。器と台が分かれていて洗いやすい。ただ、長い脚を付けても少し低めに感じるそうで、もっと高い脚の選択肢や、台だけの買い足しができるとよいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/','rakuten','415921_10000005:20260618:e488ee69:o20260615:s4'),
('petfun-adjustable-food-bowl-stand','チワワ用にミニサイズを選んだ。やや大きめだが余裕があり、首も楽そうに食べているように見える。器が重く、割れにくい素材ならもっとよい、という理由で星1つ分を減点した。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415921_10000005/1.1/','rakuten','415921_10000005:20261108:e7a86303:o20261105:s4'),
('7life-lift-food-bowl-stand-double','1歳半の豆柴に使用。水のこぼれがなくなり、早食いも落ち着いた。ただ、豆柴には全体にやや大きめ、という感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/','rakuten','379634_10000703:20260102:6191a773:o20251228:s4'),
('7life-lift-food-bowl-stand-double','生後6か月・27kgの超大型犬に使用。早食い対策としては効き、食事にかかる時間が倍近くになった。溝が深いので、小型犬や鼻の短い犬には向かないと見ている。水入れの水はねを防ぐ効果は薄く、説明書が英語で、脚の高さ調整にも苦労した。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/','rakuten','379634_10000703:20260926:faaaaf22:o20260919:s4'),
('7life-lift-food-bowl-stand-double','アメリカンコッカーに使用。それまでの早食い防止の皿では食べにくそうだったという。目の不自由な犬でも水を問題なく飲めた。説明書が英語だった点は残念だが、全体の満足度は高い。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/','rakuten','379634_10000703:20260209:48a5449d:o20260205:s5'),
('7life-lift-food-bowl-stand-double','噛まずに飲み込んでしまう犬が、慣れてからはゆっくり食べるようになった。ただ、食べ終わったあとに器の縁をかじってボロボロにしてしまい、2つ目を買うことになったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/','rakuten','379634_10000703:20260915:482b8f69:o20260831:s4'),
('7life-lift-food-bowl-stand-double','8歳のラブラドールに使用。滑り止め付きの器でも押して動かしてしまうため、固定できて高さのある台を探していた。高さの調整や水はね防止の工夫に満足し、首や背骨への負担が減ったと飼い主は感じている。犬自身は、まだ早食いぎみのままの様子。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/','rakuten','379634_10000703:20260503:7e8e5e0a:o20260427:s5'),
('7life-lift-food-bowl-stand-double','ゴールデンレトリバー（5か月）に使用。やんちゃで水入れのプレートを叩いて倒してしまう。高さの調整と安定感はよいが、早食い防止の凹凸が深く、最後まで食べきれないとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379634_10000703/1.1/','rakuten','379634_10000703:20260224:482b8f69:o20260213:s5'),
('iam-natural-table-food-bowl','Mダックスの飼い主。木製の台にカビが出たため、買い替えた。丸洗いできて手入れしやすく、満足しているという。付属の大きな皿は使っていない。軽いので、ロボット掃除機に動かされてしまうことがある。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/390310_10000438/1.1/','rakuten','390310_10000438:20260111:482b8f69:o20260109:s5'),
('iam-natural-table-food-bowl','ややぽっちゃりしたポメラニアン用。水をこぼしやすく、木製の箱型の台では掃除が大変だったため買い替えた。とても怖がりなので、新しい台に慣れるまでに時間がかかりそうとのこと。大きさや高さは合っていそうだと見ている（使い始め前の感想）。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/390310_10000438/1.1/','rakuten','390310_10000438:20251214:482b8f69:o20251204:s5'),
('iam-natural-table-food-bowl','愛犬の誕生日に合わせて買った。軽くて拭いたり洗ったりしやすく、フードが飛び散りにくい作りもよいと感じている。見た目もおしゃれで気に入ったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/390310_10000438/1.1/','rakuten','390310_10000438:20251009:de21c66d:o20251007:s5'),
('iam-natural-table-food-bowl','高さがちょうどよく、頭を下げずに食べられて楽そうだと感じた。梱包が大げさだったことと、ロゴが多い点が気になり、星を1つ減らしたが、そのほかはおおむね満足とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/390310_10000438/1.1/','rakuten','390310_10000438:20240210:2d0c78ac:o20240208:s4'),
('kamiina-tilted-ceramic-food-bowl','神経質で、器が変わると食べないことがある犬だったが、届いてすぐ、いつもどおり完食した。手触りがよく洗いやすい。高さと傾きもちょうどよいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/416445_10000004/1.1/','rakuten','416445_10000004:20260827:482b8f69:o20260826:s5'),
('kamiina-tilted-ceramic-food-bowl','体高のある愛犬のために、高さのある器を探して買った。新しいものを警戒するので、まずおやつを入れて慣らした。洗いやすく乾きも早い。一方で、体高が高い犬だと、ハイタイプでも頭が下がりぎみになる、と指摘している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/416445_10000004/1.1/','rakuten','416445_10000004:20260819:9f54c439:o20260816:s4'),
('kamiina-tilted-ceramic-food-bowl','マンチカン用に選んだモスグリーンが気に入り、シーズー用にもロータイプのベージュを買い足した（猫と犬の両方で使っている投稿）。パステルイエローのような色合いがかわいく、高さもちょうどよいと感じたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/416445_10000004/1.1/','rakuten','416445_10000004:20260419:088fdaac:o20260416:s5'),
('petbamu-tilted-ceramic-food-bowl','新しく迎えたポメ柴のために買った。高さがちょうどよく、白でシンプルなので、ほかの物とも合わせやすい。食べ終えるとすぐ寝転がっていた、という様子も書かれている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415044_10000009/1.1/m3-mf2-sort1/','rakuten','415044_10000009:20250729:7f4a2798:o20250721:s5'),
('petbamu-tilted-ceramic-food-bowl','チワワ用にライトピンクを選んだ。写真どおりの色で、高さがあってしっかりしており、食事中に動かず、食べやすそうにしている様子。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415044_10000009/1.1/m3-mf2-sort1/','rakuten','415044_10000009:20250525:f5d0c1a3:o20250515:s5'),
('petbamu-tilted-ceramic-food-bowl','食欲が落ちていた、まもなく17歳のミニチュアダックスが、高さと角度のあるこの器に替えてからは、立って食べて完食するようになったという。銀のスプーンで混ぜると器の表面に傷が付くため、改良してほしいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/415044_10000009/1.1/m3-mf2-sort1/','rakuten','415044_10000009:20260913:de3aeb4f:o20260909:s4')
)
INSERT INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (
  SELECT 1 FROM review_sources x
  WHERE x.source_platform=s.source_platform AND x.source_review_id=s.source_review_id
);
