-- 毎日小記事（2026-12-22）：犬の消臭スプレー（/dog-deodorizer-guide）
-- 変更理由：小記事の商品5件と、楽天市場の公開購入者レビュー27件の要約を追加する（追加のみ）。新カテゴリ dog-deodorizer。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁）。
-- 犬の判定：本文に犬・愛犬・仔犬・犬種名などがある投稿だけ。猫・種類の記載なしの投稿は使わない。傷口や口の中など、消臭以外の使い方を書いた投稿は使わない。
-- 想定追加件数：products 5 / reviews 27 / review_sources 27。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。
-- 注意：楽天のレビューは全件に「さらに表示」があり、折りたたみの有無は取得ツールでは確認できない。取得できた本文が文として完結している投稿だけを要約した（運営者の判断は未決）。
-- 適用済み（2026-12-22 JST・Cloudflare接続のD1クエリでINSERTのみ）：reviews 3,635（最大ID 3685）→3,662（3712）、products 312→317、review_sources 2,040→2,067。ID3685以下の要約の合計文字数220,922は前後一致。新27件の文字数合計1,732はローカルSQLと一致。全件に出典1件・URL不一致0。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('baumama-deodorant-grooming', 'Madame Phoenix 消臭洗浄液バウママ（無香・グルーミングスプレー）', 'dog-deodorizer', 'https://www.amazon.co.jp/s?k=%E3%83%90%E3%82%A6%E3%83%9E%E3%83%9E+%E6%B6%88%E8%87%AD%E3%82%B9%E3%83%97%E3%83%AC%E3%83%BC+%E7%8A%AC+%E7%84%A1%E9%A6%99&tag=100things-22', 1),
('baumama-aomori-hiba-deodorant', 'Madame Phoenix 青森ヒバのペット用消臭スプレー', 'dog-deodorizer', 'https://www.amazon.co.jp/s?k=%E9%9D%92%E6%A3%AE%E3%83%92%E3%83%90+%E6%B6%88%E8%87%AD%E3%82%B9%E3%83%97%E3%83%AC%E3%83%BC+%E3%83%9A%E3%83%83%E3%83%88+Madame+Phoenix&tag=100things-22', 1),
('pettan-kirei-water-greenforest', 'ぺったんPET キレイウォーター グリーンフォレスト（ペット用消臭・除菌スプレー）', 'dog-deodorizer', 'https://www.amazon.co.jp/s?k=%E3%82%AD%E3%83%AC%E3%82%A4%E3%82%A6%E3%82%A9%E3%83%BC%E3%82%BF%E3%83%BC+%E3%82%B0%E3%83%AA%E3%83%BC%E3%83%B3%E3%83%95%E3%82%A9%E3%83%AC%E3%82%B9%E3%83%88+%E3%83%9A%E3%83%83%E3%83%88+%E6%B6%88%E8%87%AD&tag=100things-22', 1),
('peletty-pet-deodorant-500', 'Peletty（ペレッティー）ペット用除菌・消臭スプレー 500ml', 'dog-deodorizer', 'https://www.amazon.co.jp/s?k=Peletty+%E3%83%9A%E3%83%AC%E3%83%83%E3%83%86%E3%82%A3%E3%83%BC+500ml+%E6%B6%88%E8%87%AD%E3%82%B9%E3%83%97%E3%83%AC%E3%83%BC+%E3%83%9A%E3%83%83%E3%83%88&tag=100things-22', 1),
('hugme-mamoshu-50', 'HUGME マモッシュ ペット用除菌・消臭スプレー 50ml', 'dog-deodorizer', 'https://www.amazon.co.jp/s?k=HUGME+%E3%83%9E%E3%83%A2%E3%83%83%E3%82%B7%E3%83%A5+%E6%B6%88%E8%87%AD%E3%82%B9%E3%83%97%E3%83%AC%E3%83%BC+%E3%83%9A%E3%83%83%E3%83%88&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('baumama-deodorant-grooming',NULL,NULL,NULL,'puppy','届いてすぐ水で薄め、おしっこのあとの床やマット、汚れが付いた仔犬の体にも吹きかけた。においがすぐ引き、仔犬も嫌がらなかったので、また買うつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000012/1.1/'),
('baumama-deodorant-grooming',NULL,NULL,NULL,NULL,'犬のトイレのにおいが気になって購入。使い始めてから前よりもましになった、という短めの投稿。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000012/1.1/'),
('baumama-deodorant-grooming',NULL,NULL,'long',NULL,'湿気の多い日のこもったにおいや、室内トイレのあとに活躍。おしっこが付いた長いお尻まわりの毛にも使え、犬は嫌がらなかったそう。薄めて使えるのでお得とも感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000012/1.1/'),
('baumama-deodorant-grooming',NULL,NULL,NULL,'senior','老犬の介護で、おむつと、それを捨てるゴミ箱のにおいに使用。気にならない程度まで落ち着き、握りやすいボトルも助かると書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000012/1.1/'),
('baumama-deodorant-grooming','ゴールデンレトリバー',NULL,NULL,NULL,'体に吹きかけてタオルで拭き、ブラッシングする流れで約2週間。香りを嫌がる様子はなく、におい戻りの悩みが少しずつ軽くなってきたと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000012/1.1/'),
('baumama-deodorant-grooming','ヨークシャーテリア',NULL,NULL,NULL,'毎朝のブラッシングに使うと、絡まりが減って時間も短くなった。一方で毛がふわふわしすぎてしっとり感が減ったことと、エタノール入りなのが気になるという。店の返信は「食品用で1％」。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000012/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('baumama-aomori-hiba-deodorant',NULL,NULL,NULL,'senior','10年以上使い続けていて、老犬の粗相の後始末にも出番がある。10倍に薄めても手ごたえはあるが、においを消し切るにはたっぷりかけて何度か拭くことが必要だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000114/1.1/'),
('baumama-aomori-hiba-deodorant','ポメラニアン',NULL,NULL,'puppy','排せつ物のにおい対策に10〜15倍に薄めて使用。ヒバの香りが気に入っていて安心感もあるが、値段がもう少し下がるとうれしいので星を1つ引いたとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000114/1.1/'),
('baumama-aomori-hiba-deodorant','ポメラニアン',NULL,NULL,'puppy','まだシャンプーができない時期の子犬の体やケージ、粗相した場所に使った。ほのかな香りが残り、毛の手触りもやわらかくなったように感じたそう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000114/1.1/'),
('baumama-aomori-hiba-deodorant','ダックスフンド',NULL,NULL,NULL,'ブラッシングのあとの足拭き、寝床のまわり、トイレと、家じゅうで使っている長年のリピーター。薄めて使えるところを気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000114/1.1/'),
('baumama-aomori-hiba-deodorant',NULL,NULL,NULL,'puppy','トイレの練習中で出番が多く、以前の市販品はすぐ空になった。薄めるタイプは割安で場所も取らないが、ボトルが地味なので入れ替えるつもりと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000114/1.1/'),
('baumama-aomori-hiba-deodorant',NULL,NULL,NULL,NULL,'犬のベッドやぬいぐるみ、ソファに使い、漂白剤で落ちなかったにおいが取れたと感じた。ただし香りはすぐ消えるので、もう少し強くてもよいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/235380_10000114/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('pettan-kirei-water-greenforest',NULL,NULL,NULL,NULL,'犬がスプレーの吹きかけを嫌がるため、タオルに含ませて散歩後の足拭きに使っている。さわやかな香りは気に入っていて、また注文する予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000046/1.1/'),
('pettan-kirei-water-greenforest','トイプードル',NULL,NULL,'puppy','香りはすっきりしていて使い道も多い。ただ、子犬の体にかけた部分の毛がチリチリになることがあり、濡れたせいかもしれないと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000046/1.1/'),
('pettan-kirei-water-greenforest','柴犬',NULL,NULL,NULL,'夜の散歩のあとの除菌用に購入。柴犬が嫌がらずに吹きかけさせてくれたので、買ってよかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000046/1.1/'),
('pettan-kirei-water-greenforest',NULL,NULL,NULL,NULL,'トリミングに行けなくなった犬の体臭対策として、においが気になる前から使い始めた。効き目はまだ分からないものの、香りは好みとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000046/1.1/'),
('pettan-kirei-water-greenforest',NULL,NULL,NULL,NULL,'香りがさわやかで、犬にもやさしそうな印象を受けた、という短い感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000046/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('peletty-pet-deodorant-500',NULL,NULL,NULL,NULL,'ソファにされたおしっこを拭き取ってから吹きかけ、少し置くと尿のにおいが分からなくなった。噴いた時の塩素っぽいにおいはあるが、犬は嫌がらなかったそう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/341872_10000735/1.1/'),
('peletty-pet-deodorant-500',NULL,NULL,NULL,NULL,'犬がくしゃみをしないところを高く評価。ただし中身が減ってくると噴き出しにくくなるのが難点という（店の返信は、詰め替えれば戻るとの説明）。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/341872_10000735/1.1/'),
('peletty-pet-deodorant-500',NULL,NULL,NULL,NULL,'愛犬のために選び、おしっこのにおいが取れたので買ってよかった、という簡潔な投稿。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/341872_10000735/1.1/'),
('peletty-pet-deodorant-500',NULL,NULL,NULL,NULL,'犬を迎えて、トイレからはみ出した跡や布ものに使用。よく効くと感じ、動物病院でも使われている点にも触れていて、切れる前に買い足したいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/341872_10000735/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('hugme-mamoshu-50','トイプードル',NULL,NULL,NULL,'ソファやトイレまわりに2〜3回吹くと、においがかなり気にならなくなった。無添加なので小さな子どもがいる家でも安心だと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/377458_10000039/1.1/'),
('hugme-mamoshu-50','トイプードル',NULL,NULL,NULL,'粗相の場所を拭いて乾かしてから吹くと、同じ所ではしなくなり、トイレシートでできる回数も増えてきた。それでも別の場所での失敗はまだ続いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/377458_10000039/1.1/'),
('hugme-mamoshu-50',NULL,NULL,NULL,NULL,'トレーの縁をまたいでしまう犬の、はみ出し対策に毎日使用。においのないところは安心で、効き目は少しずつという印象なのでしばらく様子を見るそう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/377458_10000039/1.1/'),
('hugme-mamoshu-50',NULL,NULL,NULL,NULL,'犬のにおいが気になって試すと、しっかり消えた。値段がもう少し手ごろだと助かるとも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/377458_10000039/1.1/'),
('hugme-mamoshu-50',NULL,NULL,NULL,NULL,'トイレの周囲と犬用のゴミ箱に使い、1回でもにおいがだいぶ軽くなった。不満は価格だけ、という内容。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/377458_10000039/1.1/'),
('hugme-mamoshu-50',NULL,NULL,NULL,NULL,'2回目の注文で、消臭の力は高く評価。おしっこのしつけはまだ苦戦中で、中身だけの詰め替えも売ってほしいという要望を添えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/377458_10000039/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

WITH s(product_id,summary,source_review_id) AS (
VALUES
('baumama-deodorant-grooming','届いてすぐ水で薄め、おしっこのあとの床やマット、汚れが付いた仔犬の体にも吹きかけた。においがすぐ引き、仔犬も嫌がらなかったので、また買うつもりだという。','235380_10000012:20251217:924b7e69:o20251205:s5'),
('baumama-deodorant-grooming','犬のトイレのにおいが気になって購入。使い始めてから前よりもましになった、という短めの投稿。','235380_10000012:20250617:e662f866:o20250516:s5'),
('baumama-deodorant-grooming','湿気の多い日のこもったにおいや、室内トイレのあとに活躍。おしっこが付いた長いお尻まわりの毛にも使え、犬は嫌がらなかったそう。薄めて使えるのでお得とも感じている。','235380_10000012:20110908:8123c10d:o20110904:s5'),
('baumama-deodorant-grooming','老犬の介護で、おむつと、それを捨てるゴミ箱のにおいに使用。気にならない程度まで落ち着き、握りやすいボトルも助かると書いている。','235380_10000012:20120620:482b8f69:o20120616:s5'),
('baumama-deodorant-grooming','体に吹きかけてタオルで拭き、ブラッシングする流れで約2週間。香りを嫌がる様子はなく、におい戻りの悩みが少しずつ軽くなってきたと感じている。','235380_10000012:20110524:482b8f69:o20110522:s4'),
('baumama-deodorant-grooming','毎朝のブラッシングに使うと、絡まりが減って時間も短くなった。一方で毛がふわふわしすぎてしっとり感が減ったことと、エタノール入りなのが気になるという。店の返信は「食品用で1％」。','235380_10000012:20201222:482b8f69:o20201219:s4')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);

WITH s(product_id,summary,source_review_id) AS (
VALUES
('baumama-aomori-hiba-deodorant','10年以上使い続けていて、老犬の粗相の後始末にも出番がある。10倍に薄めても手ごたえはあるが、においを消し切るにはたっぷりかけて何度か拭くことが必要だという。','235380_10000114:20260927:020278db:o20260814:s5'),
('baumama-aomori-hiba-deodorant','排せつ物のにおい対策に10〜15倍に薄めて使用。ヒバの香りが気に入っていて安心感もあるが、値段がもう少し下がるとうれしいので星を1つ引いたとのこと。','235380_10000114:20210929:4dcbf3d0:o20210924:s4'),
('baumama-aomori-hiba-deodorant','まだシャンプーができない時期の子犬の体やケージ、粗相した場所に使った。ほのかな香りが残り、毛の手触りもやわらかくなったように感じたそう。','235380_10000114:20130712:f11299ba:o20130704:s5'),
('baumama-aomori-hiba-deodorant','ブラッシングのあとの足拭き、寝床のまわり、トイレと、家じゅうで使っている長年のリピーター。薄めて使えるところを気に入っている。','235380_10000114:20220220:482b8f69:o20220211:s5'),
('baumama-aomori-hiba-deodorant','トイレの練習中で出番が多く、以前の市販品はすぐ空になった。薄めるタイプは割安で場所も取らないが、ボトルが地味なので入れ替えるつもりと書いている。','235380_10000114:20200916:482b8f69:o20200914:s5'),
('baumama-aomori-hiba-deodorant','犬のベッドやぬいぐるみ、ソファに使い、漂白剤で落ちなかったにおいが取れたと感じた。ただし香りはすぐ消えるので、もう少し強くてもよいという。','235380_10000114:20140110:f0649397:o20131006:s4')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);

WITH s(product_id,summary,source_review_id) AS (
VALUES
('pettan-kirei-water-greenforest','犬がスプレーの吹きかけを嫌がるため、タオルに含ませて散歩後の足拭きに使っている。さわやかな香りは気に入っていて、また注文する予定。','267834_10000046:20140523:482b8f69:o20140420:s5'),
('pettan-kirei-water-greenforest','香りはすっきりしていて使い道も多い。ただ、子犬の体にかけた部分の毛がチリチリになることがあり、濡れたせいかもしれないと書いている。','267834_10000046:20130129:482b8f69:o20130124:s4'),
('pettan-kirei-water-greenforest','夜の散歩のあとの除菌用に購入。柴犬が嫌がらずに吹きかけさせてくれたので、買ってよかったという。','267834_10000046:20230331:d77d2e71:o20230326:s4'),
('pettan-kirei-water-greenforest','トリミングに行けなくなった犬の体臭対策として、においが気になる前から使い始めた。効き目はまだ分からないものの、香りは好みとのこと。','267834_10000046:20220824:b314bfec:o20220810:s5'),
('pettan-kirei-water-greenforest','香りがさわやかで、犬にもやさしそうな印象を受けた、という短い感想。','267834_10000046:20200718:196e02fc:o20200705:s5')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);

WITH s(product_id,summary,source_review_id) AS (
VALUES
('peletty-pet-deodorant-500','ソファにされたおしっこを拭き取ってから吹きかけ、少し置くと尿のにおいが分からなくなった。噴いた時の塩素っぽいにおいはあるが、犬は嫌がらなかったそう。','341872_10000735:20261128:482b8f69:o20261118:s4'),
('peletty-pet-deodorant-500','犬がくしゃみをしないところを高く評価。ただし中身が減ってくると噴き出しにくくなるのが難点という（店の返信は、詰め替えれば戻るとの説明）。','341872_10000735:20261215:482b8f69:o20260910:s5'),
('peletty-pet-deodorant-500','愛犬のために選び、おしっこのにおいが取れたので買ってよかった、という簡潔な投稿。','341872_10000735:20261003:83b042d6:o20260929:s5'),
('peletty-pet-deodorant-500','犬を迎えて、トイレからはみ出した跡や布ものに使用。よく効くと感じ、動物病院でも使われている点にも触れていて、切れる前に買い足したいという。','341872_10000735:20260910:482b8f69:o20260905:s5')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);

WITH s(product_id,summary,source_review_id) AS (
VALUES
('hugme-mamoshu-50','ソファやトイレまわりに2〜3回吹くと、においがかなり気にならなくなった。無添加なので小さな子どもがいる家でも安心だと感じている。','377458_10000039:20261002:654e551b:o20260930:s5'),
('hugme-mamoshu-50','粗相の場所を拭いて乾かしてから吹くと、同じ所ではしなくなり、トイレシートでできる回数も増えてきた。それでも別の場所での失敗はまだ続いている。','377458_10000039:20261130:482b8f69:o20261001:s4'),
('hugme-mamoshu-50','トレーの縁をまたいでしまう犬の、はみ出し対策に毎日使用。においのないところは安心で、効き目は少しずつという印象なのでしばらく様子を見るそう。','377458_10000039:20260612:482b8f69:o20260603:s4'),
('hugme-mamoshu-50','犬のにおいが気になって試すと、しっかり消えた。値段がもう少し手ごろだと助かるとも書いている。','377458_10000039:20251227:6ecb0aea:o20251221:s4'),
('hugme-mamoshu-50','トイレの周囲と犬用のゴミ箱に使い、1回でもにおいがだいぶ軽くなった。不満は価格だけ、という内容。','377458_10000039:20261002:8eb25afe:o20260930:s4'),
('hugme-mamoshu-50','2回目の注文で、消臭の力は高く評価。おしっこのしつけはまだ苦戦中で、中身だけの詰め替えも売ってほしいという要望を添えている。','377458_10000039:20260810:c41c1de2:o20260731:s4')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);
