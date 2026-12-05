-- 毎日小記事（2026-12-06）：犬の吸水タオル（/dog-towel-dry-guide）
-- 変更理由：小記事「犬の吸水タオルの選び方」の商品3件と、楽天市場の公開購入者レビュー16件の要約を追加する（追加のみ）。新カテゴリ dog-towel。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目（いぬふき 全83件中、Dellepico 全510件中、JS U.S.A 全16件＝1ページで全件）。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）16行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは「〇〇さん」の表示どおりの文字列のsha256先頭8桁）。
-- 犬の判定：本文に 犬／愛犬／ワンちゃん／ワンコ／わんこ／犬種名 がある投稿だけを対象にした（散歩・シャンプーの語だけの投稿、猫の投稿、未使用での投稿は除外）。
-- 想定追加件数：products 3 / reviews 16 / review_sources 16。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：登録候補16件すべて（100%）を、別の質問文で出典ページを開き直して照合。投稿日・星・注文日・表示名・内容の要点が16件とも一致（同じ取得ツールのため独立した手段ではない）。
--   一致した投稿でも、読み取りによって出たり出なかったりした細部（マルチーズの投稿の足拭きの用途、柴犬の投稿の「大きめの犬」、チワックスの投稿のサイズ表記の食い違い、フレンチブルドッグの投稿の「楽しみにしていた」）は要約から外した。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が出典ページで読めた本文から作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('honda-towel-inufuki-set', '本多タオル いぬふき（吸水タオル1枚＋グローブ2枚のセット）', 'dog-towel', 'https://www.amazon.co.jp/s?k=%E6%9C%AC%E5%A4%9A%E3%82%BF%E3%82%AA%E3%83%AB+%E3%81%84%E3%81%AC%E3%81%B5%E3%81%8D+%E7%8A%AC%E7%94%A8+%E3%82%BF%E3%82%AA%E3%83%AB+%E3%82%B0%E3%83%AD%E3%83%BC%E3%83%96&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('dellepico-pet-absorbent-towel', 'Dellepico ペット用吸水タオル（マイクロファイバー・大判 約115×60cm）', 'dog-towel', 'https://www.amazon.co.jp/s?k=Dellepico+%E3%83%9A%E3%83%83%E3%83%88%E7%94%A8+%E5%90%B8%E6%B0%B4%E3%82%BF%E3%82%AA%E3%83%AB&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('jsusa-pet-nanofiber-towel', 'JS U.S.A ペットタオル（ナノファイバーの吸水バスタオル・サイズ違いあり）', 'dog-towel', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E5%90%B8%E6%B0%B4%E3%82%BF%E3%82%AA%E3%83%AB+%E3%83%8A%E3%83%8E%E3%83%95%E3%82%A1%E3%82%A4%E3%83%90%E3%83%BC+%E3%83%90%E3%82%B9%E3%82%BF%E3%82%AA%E3%83%AB&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('honda-towel-inufuki-set','ダックス',NULL,NULL,'multi speed','ダックス2頭を乾かすのにいつも時間がかかっていたが、使い始めて短くなった。片手にグローブをはめ、もう片方の手でドライヤーを当てるやり方が特に早いそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/'),
('honda-towel-inufuki-set','トイプードル・チワワ',NULL,NULL,'multi face','トイプードルとチワワの2匹を拭くと、タオルが重くなるほど水を吸った。顔まわりや耳はグローブが便利。ただ手袋が大きめで、こすっているうちに抜けてしまうため、手首にゴムを付けるなどの改良を望んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/'),
('honda-towel-inufuki-set','ロングコートチワワ',NULL,'long',NULL,'毛の多いロングコートチワワの足を、シャンプー後に拭くのにハンド型が重宝している。一方で、手の大きい夫にはきつく、ほぼ投稿者だけが使っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/'),
('honda-towel-inufuki-set','フレンチブルドッグ',NULL,NULL,NULL,'16kgのフレンチブルドッグに大きさがちょうどよく、拭きやすかった。グローブは犬にかじられてしまい、自分の髪を拭く用に回すことにしたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/'),
('honda-towel-inufuki-set','ラブラドール','large',NULL,NULL,'ラブラドールにも問題なく使えた。タオル1枚でも足りるが、別のタオルと組み合わせればドライヤーの前に水気の大半を取れるとのこと。グローブの使い心地もよかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/'),
('honda-towel-inufuki-set',NULL,NULL,'long','speed','4kgの長毛の犬を拭くには十分な大きさ。ドライヤーを当てながらグローブでなでると、乾くまでの時間が大きく縮まった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/'),
('dellepico-pet-absorbent-towel',NULL,'medium','short single','scared speed','ドライヤーが苦手な20kgの中型犬（短毛のシングルコート）用。綿のバスタオルは3枚使っても乾ききらず、ドライヤーに15分ほどかかっていたのが、このタオル2枚で約5分まで減った。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/'),
('dellepico-pet-absorbent-towel','ロングチワワ',NULL,NULL,'puppy scared','ロングチワワの子犬の初めてのシャンプーで使用。ドライヤーの音を怖がるのでタオルで拭く工程が大事で、拭いただけで半分ほど乾いた状態になった。濃いグレーの色も清潔に見えて好評。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/'),
('dellepico-pet-absorbent-towel',NULL,NULL,NULL,'multi','雨でずぶ濡れになった犬たちを拭いた。普通のバスタオルでは脇やおなかに湿り気が残ることがあったが、これはしっかり乾き、驚いたと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/'),
('dellepico-pet-absorbent-towel','柴犬',NULL,NULL,'puppy','7か月・9.7kgの柴犬の初シャンプーで使った。ブラッシングが足りていなかったこともあり、1枚では拭ききれなかった。吸水力には満足していて、別の色を買い足すつもりだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/'),
('dellepico-pet-absorbent-towel','マルチーズ',NULL,NULL,NULL,'3kgのマルチーズの全身をすっぽり包んで拭ける大きさ。普通のタオルより柔らかく、足跡の柄もかわいいと気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/'),
('dellepico-pet-absorbent-towel','プードル',NULL,NULL,NULL,'シャンプー後の4kgのプードルを拭くのに、ちょうどいいサイズだったという短い投稿。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/'),
('jsusa-pet-nanofiber-towel','チワックス',NULL,NULL,NULL,'5キロ弱のチワックスに合う大きさで、ふわっとした生地がよく水を吸ってくれると評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10004148/1.1/'),
('jsusa-pet-nanofiber-towel',NULL,'medium large',NULL,'multi scared','中型犬と大型犬に1枚ずつ用意。2頭ともドライヤーが苦手で、以前はバスタオルを何枚も使い、あとは自然に乾くのを待っていた。雨の日に使うと毛が早く乾き、犬たちも濡れを気にしなくなった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10004148/1.1/'),
('jsusa-pet-nanofiber-towel',NULL,'large',NULL,'travel','川遊びのあとに大型犬を拭く目的で購入。よく吸って乾きも早く助かっているが、大型犬にはもう一回り大きいサイズでもよかったと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10004148/1.1/'),
('jsusa-pet-nanofiber-towel',NULL,NULL,NULL,'senior speed','18歳のシニア犬をお風呂に入れるとき、体の負担を減らして早く済ませたくて選んだ。水をよく吸ってくれたと短く報告している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10004148/1.1/')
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
('honda-towel-inufuki-set','ダックス2頭を乾かすのにいつも時間がかかっていたが、使い始めて短くなった。片手にグローブをはめ、もう片方の手でドライヤーを当てるやり方が特に早いそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/','rakuten','406831_10000206:20261122:7278150e:o20260822:s4'),
('honda-towel-inufuki-set','トイプードルとチワワの2匹を拭くと、タオルが重くなるほど水を吸った。顔まわりや耳はグローブが便利。ただ手袋が大きめで、こすっているうちに抜けてしまうため、手首にゴムを付けるなどの改良を望んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/','rakuten','406831_10000206:20241223:982f0bb2:o20240910:s4'),
('honda-towel-inufuki-set','毛の多いロングコートチワワの足を、シャンプー後に拭くのにハンド型が重宝している。一方で、手の大きい夫にはきつく、ほぼ投稿者だけが使っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/','rakuten','406831_10000206:20251009:ad0d4271:o20251005:s4'),
('honda-towel-inufuki-set','16kgのフレンチブルドッグに大きさがちょうどよく、拭きやすかった。グローブは犬にかじられてしまい、自分の髪を拭く用に回すことにしたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/','rakuten','406831_10000206:20240906:869257cd:o20240825:s5'),
('honda-towel-inufuki-set','ラブラドールにも問題なく使えた。タオル1枚でも足りるが、別のタオルと組み合わせればドライヤーの前に水気の大半を取れるとのこと。グローブの使い心地もよかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/','rakuten','406831_10000206:20240905:482b8f69:o20240810:s5'),
('honda-towel-inufuki-set','4kgの長毛の犬を拭くには十分な大きさ。ドライヤーを当てながらグローブでなでると、乾くまでの時間が大きく縮まった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/406831_10000206/1.1/','rakuten','406831_10000206:20240917:482b8f69:o20240905:s5'),
('dellepico-pet-absorbent-towel','ドライヤーが苦手な20kgの中型犬（短毛のシングルコート）用。綿のバスタオルは3枚使っても乾ききらず、ドライヤーに15分ほどかかっていたのが、このタオル2枚で約5分まで減った。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/','rakuten','375784_10000020:20260912:482b8f69:o20260911:s5'),
('dellepico-pet-absorbent-towel','ロングチワワの子犬の初めてのシャンプーで使用。ドライヤーの音を怖がるのでタオルで拭く工程が大事で、拭いただけで半分ほど乾いた状態になった。濃いグレーの色も清潔に見えて好評。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/','rakuten','375784_10000020:20260915:c82f677f:o20260904:s5'),
('dellepico-pet-absorbent-towel','雨でずぶ濡れになった犬たちを拭いた。普通のバスタオルでは脇やおなかに湿り気が残ることがあったが、これはしっかり乾き、驚いたと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/','rakuten','375784_10000020:20260918:cb27081e:o20260911:s5'),
('dellepico-pet-absorbent-towel','7か月・9.7kgの柴犬の初シャンプーで使った。ブラッシングが足りていなかったこともあり、1枚では拭ききれなかった。吸水力には満足していて、別の色を買い足すつもりだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/','rakuten','375784_10000020:20261201:482b8f69:o20261125:s5'),
('dellepico-pet-absorbent-towel','3kgのマルチーズの全身をすっぽり包んで拭ける大きさ。普通のタオルより柔らかく、足跡の柄もかわいいと気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/','rakuten','375784_10000020:20261124:482b8f69:o20261108:s5'),
('dellepico-pet-absorbent-towel','シャンプー後の4kgのプードルを拭くのに、ちょうどいいサイズだったという短い投稿。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/375784_10000020/1.1/','rakuten','375784_10000020:20260528:e7f5c68c:o20260430:s5'),
('jsusa-pet-nanofiber-towel','5キロ弱のチワックスに合う大きさで、ふわっとした生地がよく水を吸ってくれると評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10004148/1.1/','rakuten','372133_10004148:20260904:482b8f69:o20260830:s4'),
('jsusa-pet-nanofiber-towel','中型犬と大型犬に1枚ずつ用意。2頭ともドライヤーが苦手で、以前はバスタオルを何枚も使い、あとは自然に乾くのを待っていた。雨の日に使うと毛が早く乾き、犬たちも濡れを気にしなくなった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10004148/1.1/','rakuten','372133_10004148:20240830:9925cff0:o20240819:s4'),
('jsusa-pet-nanofiber-towel','川遊びのあとに大型犬を拭く目的で購入。よく吸って乾きも早く助かっているが、大型犬にはもう一回り大きいサイズでもよかったと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10004148/1.1/','rakuten','372133_10004148:20230624:482b8f69:o20230512:s5'),
('jsusa-pet-nanofiber-towel','18歳のシニア犬をお風呂に入れるとき、体の負担を減らして早く済ませたくて選んだ。水をよく吸ってくれたと短く報告している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10004148/1.1/','rakuten','372133_10004148:20230527:482b8f69:o20230501:s5')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
