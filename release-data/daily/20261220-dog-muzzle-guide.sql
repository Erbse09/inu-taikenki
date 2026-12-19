-- 毎日小記事（2026-12-20）：犬用マズル（口輪）（/dog-muzzle-guide）
-- 変更理由：小記事の商品4件と、楽天市場の公開購入者レビュー23件の要約を追加する（追加のみ）。新カテゴリ dog-muzzle。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁）。
-- 犬の判定：本文に犬・愛犬・ワンコ・子犬・犬種名などがある投稿だけ。猫・種類の記載なしの投稿は使わない。
-- 想定追加件数：products 4 / reviews 23 / review_sources 23。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。
-- 注意：楽天のレビューは全件に「さらに表示」があり、展開後の続きは取得ツールで読めない。表示された本文が文として完結している投稿だけを要約した（運営者の判断は未決）。
-- 星の数や表示名が読み取りのたびに食い違った投稿（MouthFitの2026/03/13・2026/03/19の2件など）は入れていない。
-- 適用済み（2026-12-20・Cloudflare接続のD1クエリでINSERTのみ）：reviews 3,612（最大ID 3662）→3,635（3685）、products 308→312、review_sources 2,017→2,040。ID3662以下の要約の合計文字数219,461は前後一致。新23件の文字数合計1,461はローカルSQLと一致。全件に出典1件・URL不一致0。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('dimova-mesh-dog-muzzle', 'Dimova 犬用メッシュ口輪（トリマー監修表示・XXS〜XL）', 'dog-muzzle', 'https://www.amazon.co.jp/s?k=Dimova+%E7%8A%AC+%E5%8F%A3%E8%BC%AA+%E3%83%A1%E3%83%83%E3%82%B7%E3%83%A5&tag=100things-22', 1),
('onlineshopyk-mesh-dog-muzzle', 'ONLINESHOPYK 犬用メッシュ口輪（獣医師監修表示・サイズ調整式）', 'dog-muzzle', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E5%8F%A3%E8%BC%AA+%E3%83%A1%E3%83%83%E3%82%B7%E3%83%A5+%E7%8D%A3%E5%8C%BB%E5%B8%AB%E7%9B%A3%E4%BF%AE+ONLINESHOPYK&tag=100things-22', 1),
('imagination-duck-muzzle', 'イマジネーション アヒルマズル マズルガード（2個セット）', 'dog-muzzle', 'https://www.amazon.co.jp/s?k=%E3%82%A2%E3%83%92%E3%83%AB%E3%83%9E%E3%82%BA%E3%83%AB+%E3%83%9E%E3%82%BA%E3%83%AB%E3%82%AC%E3%83%BC%E3%83%89+%E7%8A%AC+%E5%8F%A3%E8%BC%AA&tag=100things-22', 1),
('mouthfit-dog-muzzle', 'MouthFit マウスフィット 犬用口輪（水が飲めるタイプ）', 'dog-muzzle', 'https://www.amazon.co.jp/s?k=MouthFit+%E3%83%9E%E3%82%A6%E3%82%B9%E3%83%95%E3%82%A3%E3%83%83%E3%83%88+%E7%8A%AC+%E5%8F%A3%E8%BC%AA&tag=100things-22', 1);

-- reviews: dimova-mesh-dog-muzzle
WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('dimova-mesh-dog-muzzle','ダックスフンド',NULL,NULL,NULL,'ダックス（5.5kg）にXXSのグレーを購入。ベルトをしっかり調整すると外れにくく、着けた直後は外したがる様子があったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/409836_10000031/1.1/'),
('dimova-mesh-dog-muzzle',NULL,NULL,NULL,'multi sizing','トイプードルとマルプーの2頭暮らし。最小のXXSでもマズル部分が大きく、後ろで留めると目に当たるため、縫って調整する必要があったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/409836_10000031/1.1/'),
('dimova-mesh-dog-muzzle','トイプードル',NULL,NULL,'senior','高齢のトイプードル（3.5kg）にXXSを使用。ニオイは気にならず、着け外しも簡単だったと満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/409836_10000031/1.1/'),
('dimova-mesh-dog-muzzle','ゴールデンレトリバー',NULL,NULL,NULL,'ゴールデン（42kg・8歳）にLのオレンジ。メッシュなので息苦しさは少なそうで、最初は嫌がったものの3日ほどで慣れたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/409836_10000031/1.1/'),
('dimova-mesh-dog-muzzle','ジャックラッセルテリア',NULL,NULL,'durability','ジャックラッセル（5.9kg）にXS。口まわりに余裕があって蒸れや擦れは感じなかったが、地面にこすれて傷みそうなので、追加でもう1つ買ったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/409836_10000031/1.1/'),
('dimova-mesh-dog-muzzle','マルプー',NULL,NULL,NULL,'マルプー（3.7kg・11か月）のXXSで、散歩中に拾い食いができなくなった。長めの毛が挟まって着けるのに手間取り、口輪をしても吠えは普通にできるとも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/409836_10000031/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

-- reviews: onlineshopyk-mesh-dog-muzzle
WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('onlineshopyk-mesh-dog-muzzle','ラブラドール',NULL,NULL,'sizing','黒ラブ（メス・24kg）にLを購入。やや大きめに感じたが、呼吸はしやすそうで水も飲めたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426582_10000032/1.1/'),
('onlineshopyk-mesh-dog-muzzle','柴犬',NULL,NULL,'durability','柴犬（メス・11kg）のXS。着け外しが簡単で乾きも早い。数日でベルトが緩んだため、縫い付けて使っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426582_10000032/1.1/'),
('onlineshopyk-mesh-dog-muzzle','柴犬',NULL,NULL,NULL,'柴犬（メス・7歳・12kg）にSのベージュ。水は飲みやすいと感じた一方、口先まわりの空間は広めに残るという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426582_10000032/1.1/'),
('onlineshopyk-mesh-dog-muzzle','ミニチュアダックスフンド',NULL,NULL,NULL,'ミニチュアダックス（オス・4.4kg・7か月）にXXS。散歩中の拾い食いは防げているが、鼻先が出てしまうことがあり、布を縫い足して調整しているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426582_10000032/1.1/'),
('onlineshopyk-mesh-dog-muzzle','トイプードル',NULL,NULL,NULL,'トイプードル（4kg）に使うリピート品。拾い食い対策の必需品と感じているが、鼻先の隙間から石を食べようとするので、上部を縫ってふさいでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426582_10000032/1.1/'),
('onlineshopyk-mesh-dog-muzzle','コーギー',NULL,NULL,NULL,'コーギー（1歳近く）にSを購入。無駄吠え対策が目的で、最初は外そうと暴れたものの、吠えは減ったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426582_10000032/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

-- reviews: imagination-duck-muzzle
WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('imagination-duck-muzzle','ダックスフンド',NULL,NULL,NULL,'カニヘンダックス（約4kg）にM。要求吠えがひどいときだけ着けていて、体格にぴったりだったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/405578_10000199/1.1/'),
('imagination-duck-muzzle','ミニチュアダックスフンド',NULL,NULL,NULL,'ミニチュアダックス（9kg超）にL。サイズが合っていて見た目もよいと満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/405578_10000199/1.1/'),
('imagination-duck-muzzle','マルポメ',NULL,NULL,'durability','マルポメ（1歳）にS。サイズは合ったが、噛まれてくちばし部分が取れてしまった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/405578_10000199/1.1/'),
('imagination-duck-muzzle','ダックスフンド',NULL,NULL,'multi','カニヘンダックス2頭（3.8kgと3.5kg）にM。固定の紐をかなり絞る必要があったが、口まわりは問題なく、洗える点が助かるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/405578_10000199/1.1/'),
('imagination-duck-muzzle','ミニチュアダックスフンド',NULL,NULL,NULL,'ミニチュアダックス（3.7kg）にS。サイズはぴったりで、着けたままでも吠えるが、声の大きさは下がったと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/405578_10000199/1.1/'),
('imagination-duck-muzzle','トイプードル',NULL,NULL,NULL,'トイプードル（2.5kg）にSを選び、体重に対してちょうどよいサイズだったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/405578_10000199/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

-- reviews: mouthfit-dog-muzzle
WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('mouthfit-dog-muzzle','ポメラニアン',NULL,NULL,NULL,'ポメラニアン（2.4kg）にS。散歩中の拾い食いでお腹をこわして通院が続いたのが購入のきっかけ。最初は嫌がったがすぐ慣れ、水を飲めて匂いも嗅げる。ただ、舌を出す穴が大きく、草は少し食べられてしまう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/387232_10000123/1.1/'),
('mouthfit-dog-muzzle','パグ',NULL,NULL,NULL,'パグに使用。首を振ると外れることはあるが、まっすぐ歩けば外れずに散歩できる。透明で、口輪をしている感じが少ないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/387232_10000123/1.1/'),
('mouthfit-dog-muzzle','トイプードル',NULL,NULL,NULL,'トイプードルが散歩中に木の実を食べて体調をくずし、獣医師の助言で散歩のときだけ使うことにした。すぐ慣れ、匂いは嗅げて、手入れもしやすいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/387232_10000123/1.1/'),
('mouthfit-dog-muzzle',NULL,NULL,NULL,NULL,'散歩中の誤飲防止に購入。デザインとサイズには満足だが、目の近くにフレームがあってケガが心配になった。前足で外そうとするので、毎日短い時間から慣らすのがよいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/387232_10000123/1.1/'),
('mouthfit-dog-muzzle','ミニチュアダックスフンド',NULL,NULL,'durability','ミニチュアダックス（4.8kg）にMを2回目の購入。以前使ったアヒル型の口輪は夏に口を開けにくく危険に感じたため、口が開くこちらに替えた。拾い食いは防げているが、1つ目は側面が約半年で折れたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/387232_10000123/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

-- review_sources: dimova-mesh-dog-muzzle
WITH s(product_id,summary,source_review_id) AS (
VALUES
('dimova-mesh-dog-muzzle','ダックス（5.5kg）にXXSのグレーを購入。ベルトをしっかり調整すると外れにくく、着けた直後は外したがる様子があったという。','409836_10000031:20260224:ca4bf38a:o20260219:s5'),
('dimova-mesh-dog-muzzle','トイプードルとマルプーの2頭暮らし。最小のXXSでもマズル部分が大きく、後ろで留めると目に当たるため、縫って調整する必要があったと書いている。','409836_10000031:20261210:32e0b28c:o20261208:s5'),
('dimova-mesh-dog-muzzle','高齢のトイプードル（3.5kg）にXXSを使用。ニオイは気にならず、着け外しも簡単だったと満足している。','409836_10000031:20260507:482b8f69:o20260427:s5'),
('dimova-mesh-dog-muzzle','ゴールデン（42kg・8歳）にLのオレンジ。メッシュなので息苦しさは少なそうで、最初は嫌がったものの3日ほどで慣れたという。','409836_10000031:20260302:21b235cf:o20260221:s4'),
('dimova-mesh-dog-muzzle','ジャックラッセル（5.9kg）にXS。口まわりに余裕があって蒸れや擦れは感じなかったが、地面にこすれて傷みそうなので、追加でもう1つ買ったという。','409836_10000031:20260620:759c3f8c:o20260608:s4'),
('dimova-mesh-dog-muzzle','マルプー（3.7kg・11か月）のXXSで、散歩中に拾い食いができなくなった。長めの毛が挟まって着けるのに手間取り、口輪をしても吠えは普通にできるとも書いている。','409836_10000031:20260417:482b8f69:o20260413:s5')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);

-- review_sources: onlineshopyk-mesh-dog-muzzle
WITH s(product_id,summary,source_review_id) AS (
VALUES
('onlineshopyk-mesh-dog-muzzle','黒ラブ（メス・24kg）にLを購入。やや大きめに感じたが、呼吸はしやすそうで水も飲めたという。','426582_10000032:20260326:482b8f69:o20260310:s4'),
('onlineshopyk-mesh-dog-muzzle','柴犬（メス・11kg）のXS。着け外しが簡単で乾きも早い。数日でベルトが緩んだため、縫い付けて使っているという。','426582_10000032:20260123:4c0cf5fd:o20260120:s5'),
('onlineshopyk-mesh-dog-muzzle','柴犬（メス・7歳・12kg）にSのベージュ。水は飲みやすいと感じた一方、口先まわりの空間は広めに残るという。','426582_10000032:20260319:84aada1e:o20260315:s5'),
('onlineshopyk-mesh-dog-muzzle','ミニチュアダックス（オス・4.4kg・7か月）にXXS。散歩中の拾い食いは防げているが、鼻先が出てしまうことがあり、布を縫い足して調整しているという。','426582_10000032:20260608:1ac1a624:o20260604:s4'),
('onlineshopyk-mesh-dog-muzzle','トイプードル（4kg）に使うリピート品。拾い食い対策の必需品と感じているが、鼻先の隙間から石を食べようとするので、上部を縫ってふさいでいる。','426582_10000032:20260420:482b8f69:o20260412:s4'),
('onlineshopyk-mesh-dog-muzzle','コーギー（1歳近く）にSを購入。無駄吠え対策が目的で、最初は外そうと暴れたものの、吠えは減ったという。','426582_10000032:20260703:3f01757e:o20260621:s5')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);

-- review_sources: imagination-duck-muzzle
WITH s(product_id,summary,source_review_id) AS (
VALUES
('imagination-duck-muzzle','カニヘンダックス（約4kg）にM。要求吠えがひどいときだけ着けていて、体格にぴったりだったという。','405578_10000199:20260313:eac8b09a:o20260220:s5'),
('imagination-duck-muzzle','ミニチュアダックス（9kg超）にL。サイズが合っていて見た目もよいと満足している。','405578_10000199:20260808:4cdbc988:o20260805:s5'),
('imagination-duck-muzzle','マルポメ（1歳）にS。サイズは合ったが、噛まれてくちばし部分が取れてしまった。','405578_10000199:20260709:6c204ca7:o20260705:s4'),
('imagination-duck-muzzle','カニヘンダックス2頭（3.8kgと3.5kg）にM。固定の紐をかなり絞る必要があったが、口まわりは問題なく、洗える点が助かるという。','405578_10000199:20261112:e28c82ae:o20261110:s4'),
('imagination-duck-muzzle','ミニチュアダックス（3.7kg）にS。サイズはぴったりで、着けたままでも吠えるが、声の大きさは下がったと感じている。','405578_10000199:20261019:482b8f69:o20261016:s5'),
('imagination-duck-muzzle','トイプードル（2.5kg）にSを選び、体重に対してちょうどよいサイズだったという。','405578_10000199:20260612:33b16324:o20260527:s5')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);

-- review_sources: mouthfit-dog-muzzle
WITH s(product_id,summary,source_review_id) AS (
VALUES
('mouthfit-dog-muzzle','ポメラニアン（2.4kg）にS。散歩中の拾い食いでお腹をこわして通院が続いたのが購入のきっかけ。最初は嫌がったがすぐ慣れ、水を飲めて匂いも嗅げる。ただ、舌を出す穴が大きく、草は少し食べられてしまう。','387232_10000123:20210601:482b8f69:o20210512:s4'),
('mouthfit-dog-muzzle','パグに使用。首を振ると外れることはあるが、まっすぐ歩けば外れずに散歩できる。透明で、口輪をしている感じが少ないという。','387232_10000123:20210425:d97f127c:o20210416:s5'),
('mouthfit-dog-muzzle','トイプードルが散歩中に木の実を食べて体調をくずし、獣医師の助言で散歩のときだけ使うことにした。すぐ慣れ、匂いは嗅げて、手入れもしやすいという。','387232_10000123:20210124:8bdb115f:o20210113:s5'),
('mouthfit-dog-muzzle','散歩中の誤飲防止に購入。デザインとサイズには満足だが、目の近くにフレームがあってケガが心配になった。前足で外そうとするので、毎日短い時間から慣らすのがよいと書いている。','387232_10000123:20210122:482b8f69:o20210113:s4'),
('mouthfit-dog-muzzle','ミニチュアダックス（4.8kg）にMを2回目の購入。以前使ったアヒル型の口輪は夏に口を開けにくく危険に感じたため、口が開くこちらに替えた。拾い食いは防げているが、1つ目は側面が約半年で折れたという。','387232_10000123:20221015:482b8f69:o20221008:s5')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);
