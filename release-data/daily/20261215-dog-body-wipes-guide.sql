-- 毎日小記事（2026-12-15）：犬の体拭きシート（/dog-body-wipes-guide）
-- 変更理由：小記事の商品3件と、楽天市場の公開購入者レビュー15件の要約を追加する（追加のみ）。新カテゴリ dog-body-wipes。
-- 出典：各商品の楽天市場レビュー一覧の最初のページ。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁）。
-- 犬の判定：本文か見出しに犬・愛犬・わんこ・犬種名がある投稿だけ。
-- 想定追加件数：products 3 / reviews 15 / review_sources 15。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。
-- 適用前後：reviews 3,352（最大ID 3402）→3,367（3417）、products 272→278（この回と次の回の商品6件を1文で投入）、review_sources 1,757→1,772（Cloudflare接続のD1クエリでINSERTのみ）。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('joypet-shampoo-towel-130', 'ジョイペット シャンプータオル ペット用（徳用130枚）', 'dog-body-wipes', 'https://www.amazon.co.jp/s?k=%E3%82%B8%E3%83%A7%E3%82%A4%E3%83%9A%E3%83%83%E3%83%88+%E3%82%B7%E3%83%A3%E3%83%B3%E3%83%97%E3%83%BC%E3%82%BF%E3%82%AA%E3%83%AB+%E3%83%9A%E3%83%83%E3%83%88%E7%94%A8+130%E6%9E%9A&tag=100things-22', 1),
('peppy-clinpoi-refill-150', 'PEPPY クリンポイ 詰替用150枚（大判ウェットシート）', 'dog-body-wipes', 'https://www.amazon.co.jp/s?k=PEPPY+%E3%82%AF%E3%83%AA%E3%83%B3%E3%83%9D%E3%82%A4+%E8%A9%B0%E6%9B%BF%E7%94%A8+150%E6%9E%9A+%E3%83%9A%E3%83%83%E3%83%88+%E3%82%A6%E3%82%A7%E3%83%83%E3%83%88%E3%83%86%E3%82%A3%E3%83%83%E3%82%B7%E3%83%A5&tag=100things-22', 1),
('sunnydoggy-pet-wet-80x6', 'SUNNY DOGGY ペットウェットティッシュ 80枚×6個', 'dog-body-wipes', 'https://www.amazon.co.jp/s?k=SUNNY+DOGGY+%E3%83%9A%E3%83%83%E3%83%88+%E3%82%A6%E3%82%A7%E3%83%83%E3%83%88%E3%83%86%E3%82%A3%E3%83%83%E3%82%B7%E3%83%A5+80%E6%9E%9A+6%E5%80%8B&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('joypet-shampoo-towel-130',NULL,NULL,NULL,'odor','大きめのシートがたっぷり入っていて、犬のにおいが取れるところが気に入った、という短い感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/'),
('joypet-shampoo-towel-130',NULL,NULL,NULL,'multi','風呂嫌いの猫のために使いつつ、犬にはお風呂と次のお風呂の間を埋める形で、毎日か2日に1回ほど拭いている。量が多いのも助かる点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/'),
('joypet-shampoo-towel-130',NULL,NULL,NULL,'skin','シャンプーできないときの代わりに、手軽に取り出して使える。肌が敏感な子にも問題なく使えた、との評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/'),
('joypet-shampoo-towel-130',NULL,NULL,NULL,'daily','小さい頃から使い続けている。全身がすっきりするので、ブラシをかける前や散歩帰りの一拭きに重宝。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/'),
('joypet-shampoo-towel-130','コーギー',NULL,NULL,NULL,'体調のせいで洗うのがかわいそうなコーギーがいて、このタオルで拭いている。においと汚れが取れるので満足。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/'),
('joypet-shampoo-towel-130',NULL,'small',NULL,'toilet','小型犬のトイレ後に使うには1枚が大きいため、必要な分だけ出してハサミで切っている。初めは固くて引き出しにくく、終わりごろは液が底にたまるのが惜しい点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/'),
('peppy-clinpoi-refill-150',NULL,'large',NULL,NULL,'何度も買い足している。大判で厚く、水分もしっかり含まれていて、大型犬のいる暮らしには欠かせないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/'),
('peppy-clinpoi-refill-150',NULL,'large',NULL,'multi','大型犬の足や体に加え、猫の体や粗相した床にも使う。ケースは扱いやすくシートも丈夫だが、詰め替えはやや高いと感じて星を1つ減らした。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/'),
('peppy-clinpoi-refill-150',NULL,'small',NULL,'walk','玄関に置き、散歩から戻ったら8kgの愛犬の顔・体・足・おしりまで拭く。1枚で足りるので手放せず、販売が続くことを願っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/'),
('peppy-clinpoi-refill-150','トイプードル',NULL,NULL,'walk','散歩帰りの体拭き用。使い心地には満足している一方、値段が悩みどころで、まとめ買いで1個あたりを抑えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/'),
('peppy-clinpoi-refill-150','シュナウザー',NULL,NULL,'walk','散歩の後の拭き取りに欠かさず使う長年の定番。大きくて丈夫なので、足も体も1枚で済むのがありがたい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/'),
('peppy-clinpoi-refill-150',NULL,'medium',NULL,'walk','においがないこと、大きさ、厚みが気に入ってのリピート。散歩帰りの中型犬を、体から手足の先まで1枚で拭き切れる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/'),
('sunnydoggy-pet-wet-80x6',NULL,NULL,NULL,'daily','同じ布団で寝るので、愛犬はいつもきれいにしておきたい。水分が多くて拭きやすく、手頃な値段だから惜しまず使えるのがうれしい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/423090_10000021/1.1/'),
('sunnydoggy-pet-wet-80x6','トイプードル',NULL,NULL,'mischief','2歳のトイプードルはシートを噛んで引っ張る遊びが好きだが、この品はなかなか破れないという。丈夫さに注目した投稿。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/423090_10000021/1.1/'),
('sunnydoggy-pet-wet-80x6',NULL,'large',NULL,NULL,'大型犬にも使いやすい大きさで、生地もしっかりしている。アルコールを含まない点を安心材料にし、掃除にも回して節約中。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/423090_10000021/1.1/')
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
('joypet-shampoo-towel-130','大きめのシートがたっぷり入っていて、犬のにおいが取れるところが気に入った、という短い感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/','rakuten','261122_10790763:20260619:482b8f69:o20260616:s5'),
('joypet-shampoo-towel-130','風呂嫌いの猫のために使いつつ、犬にはお風呂と次のお風呂の間を埋める形で、毎日か2日に1回ほど拭いている。量が多いのも助かる点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/','rakuten','261122_10790763:20250728:482b8f69:o20250710:s4'),
('joypet-shampoo-towel-130','シャンプーできないときの代わりに、手軽に取り出して使える。肌が敏感な子にも問題なく使えた、との評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/','rakuten','261122_10790763:20230817:482b8f69:o20230809:s5'),
('joypet-shampoo-towel-130','小さい頃から使い続けている。全身がすっきりするので、ブラシをかける前や散歩帰りの一拭きに重宝。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/','rakuten','261122_10790763:20210120:482b8f69:o20210113:s5'),
('joypet-shampoo-towel-130','体調のせいで洗うのがかわいそうなコーギーがいて、このタオルで拭いている。においと汚れが取れるので満足。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/','rakuten','261122_10790763:20200706:bd0d4ceb:o20200625:s5'),
('joypet-shampoo-towel-130','小型犬のトイレ後に使うには1枚が大きいため、必要な分だけ出してハサミで切っている。初めは固くて引き出しにくく、終わりごろは液が底にたまるのが惜しい点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/261122_10790763/1.1/','rakuten','261122_10790763:20241213:65adf9d6:o20241208:s5'),
('peppy-clinpoi-refill-150','何度も買い足している。大判で厚く、水分もしっかり含まれていて、大型犬のいる暮らしには欠かせないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/','rakuten','303046_10000817:20260711:e69ea9f9:o20260709:s5'),
('peppy-clinpoi-refill-150','大型犬の足や体に加え、猫の体や粗相した床にも使う。ケースは扱いやすくシートも丈夫だが、詰め替えはやや高いと感じて星を1つ減らした。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/','rakuten','303046_10000817:20250404:32eb2a4d:o20250325:s4'),
('peppy-clinpoi-refill-150','玄関に置き、散歩から戻ったら8kgの愛犬の顔・体・足・おしりまで拭く。1枚で足りるので手放せず、販売が続くことを願っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/','rakuten','303046_10000817:20250207:482b8f69:o20250115:s5'),
('peppy-clinpoi-refill-150','散歩帰りの体拭き用。使い心地には満足している一方、値段が悩みどころで、まとめ買いで1個あたりを抑えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/','rakuten','303046_10000817:20240305:b912effb:o20230325:s5'),
('peppy-clinpoi-refill-150','散歩の後の拭き取りに欠かさず使う長年の定番。大きくて丈夫なので、足も体も1枚で済むのがありがたい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/','rakuten','303046_10000817:20231105:482b8f69:o20230706:s5'),
('peppy-clinpoi-refill-150','においがないこと、大きさ、厚みが気に入ってのリピート。散歩帰りの中型犬を、体から手足の先まで1枚で拭き切れる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/303046_10000817/1.1/','rakuten','303046_10000817:20220113:482b8f69:o20211119:s5'),
('sunnydoggy-pet-wet-80x6','同じ布団で寝るので、愛犬はいつもきれいにしておきたい。水分が多くて拭きやすく、手頃な値段だから惜しまず使えるのがうれしい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/423090_10000021/1.1/','rakuten','423090_10000021:20261110:482b8f69:o20261101:s5'),
('sunnydoggy-pet-wet-80x6','2歳のトイプードルはシートを噛んで引っ張る遊びが好きだが、この品はなかなか破れないという。丈夫さに注目した投稿。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/423090_10000021/1.1/','rakuten','423090_10000021:20261022:b9cdcd82:o20261018:s5'),
('sunnydoggy-pet-wet-80x6','大型犬にも使いやすい大きさで、生地もしっかりしている。アルコールを含まない点を安心材料にし、掃除にも回して節約中。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/423090_10000021/1.1/','rakuten','423090_10000021:20251204:0f14ef75:o20251201:s5')
)
INSERT INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (
  SELECT 1 FROM review_sources x
  WHERE x.source_platform=s.source_platform AND x.source_review_id=s.source_review_id
);
