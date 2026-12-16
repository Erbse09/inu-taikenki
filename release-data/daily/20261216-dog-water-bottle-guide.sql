-- 毎日小記事（2026-12-16）：犬の散歩用 携帯給水ボトル（/dog-water-bottle-guide）
-- 変更理由：小記事の商品3件と、楽天市場の公開購入者レビュー16件の要約を追加する（追加のみ）。新カテゴリ dog-water-bottle。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁）。注文日の年は投稿ページの月日表示から補った（投稿日と同年か直前の年）。
-- 犬の判定：本文に犬・愛犬・ワンコ・子犬・犬種名などがある投稿だけ。猫・種類の記載なし（「ペット」「うちの子」のみ）の投稿は使わない。
-- 想定追加件数：products 3 / reviews 16 / review_sources 16。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。
-- 注意：楽天のレビューは全件に「さらに表示」があり、展開後の続きは取得ツールで読めない。表示された本文が文として完結している投稿だけを要約した（運営者の判断は未決）。
-- 適用済み（2026-12-16・Cloudflare接続のD1クエリでINSERTのみ）：reviews 3,385（最大ID 3435）→3,401（3451）、products 278→281、review_sources 1,790→1,806。ID3435以下の要約の合計文字数203,386は前後一致。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('wishsun-pet-water-bottle', 'WISH SUN ペットウォーターボトル（350ml／550ml・ワンタッチ式）', 'dog-water-bottle', 'https://www.amazon.co.jp/s?k=WISH+SUN+%E3%83%9A%E3%83%83%E3%83%88%E3%82%A6%E3%82%A9%E3%83%BC%E3%82%BF%E3%83%BC%E3%83%9C%E3%83%88%E3%83%AB+%E7%8A%AC+350ml+550ml+%E3%83%AF%E3%83%B3%E3%82%BF%E3%83%83%E3%83%81&tag=100things-22', 1),
('plusiine-pet-water-bottle-350', 'PLUSiiNE ペットウォーターボトル 350ml（ストラップ付き）', 'dog-water-bottle', 'https://www.amazon.co.jp/s?k=PLUSiiNE+%E3%83%9A%E3%83%83%E3%83%88%E3%82%A6%E3%82%A9%E3%83%BC%E3%82%BF%E3%83%BC%E3%83%9C%E3%83%88%E3%83%AB+%E7%8A%AC+350ml&tag=100things-22', 1),
('gutto-pet-water-bottle', 'Gutto ペットウォーターボトル（350ml／550ml・防水ロック付き）', 'dog-water-bottle', 'https://www.amazon.co.jp/s?k=Gutto+%E3%83%9A%E3%83%83%E3%83%88%E3%82%A6%E3%82%A9%E3%83%BC%E3%82%BF%E3%83%BC%E3%83%9C%E3%83%88%E3%83%AB+%E7%8A%AC+350ml+550ml+%E9%98%B2%E6%B0%B4%E3%83%AD%E3%83%83%E3%82%AF&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('wishsun-pet-water-bottle',NULL,NULL,NULL,NULL,'ピンク色を選んだ。小柄な家の犬にちょうどよい大きさで、飲ませながら水を出せる仕組みに犬も少し驚いた様子だったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/376048_10000101/1.1/'),
('wishsun-pet-water-bottle',NULL,NULL,NULL,NULL,'犬の散歩に欠かせず、ボトルを買い替えた。ボタンで水の出し入れができて助かると感じていて、注文から届くまでが早かった点にも触れている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/376048_10000101/1.1/'),
('wishsun-pet-water-bottle',NULL,NULL,NULL,NULL,'犬を飼い始めた父への贈り物。使いやすいと喜んでもらえた、という短い報告。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/376048_10000101/1.1/'),
('wishsun-pet-water-bottle',NULL,'small',NULL,NULL,'小型犬の家にはサイズがちょうどよかった。飲まなかった水をボトルへ戻せるので、車での移動中も助かるという。梱包がしっかりしていて発送も早かった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/376048_10000101/1.1/'),
('wishsun-pet-water-bottle',NULL,NULL,NULL,NULL,'暑い季節に他の飼い主が使っているのを見て、愛犬との外出には欠かせないと感じ、レビューも参考にして550mlを選んだ。長時間のお出かけで使う予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/376048_10000101/1.1/'),
('plusiine-pet-water-bottle-350',NULL,'small',NULL,NULL,'350mlの大きさが合っていて、飲み口の広さも小型犬にはちょうどよいと感じた。残った水をボトルに戻せるのも使いやすい点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/395013_10000656/1.1/'),
('plusiine-pet-water-bottle-350','プードル','small',NULL,NULL,'2本目の購入。トイプードルとの毎日の散歩や旅行に持っていく。飲みやすい形で使いやすいと評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/395013_10000656/1.1/'),
('plusiine-pet-water-bottle-350',NULL,NULL,NULL,'puppy','先代の犬を見送ったあとに迎えた子犬のために購入。出した水を戻せるところが決め手で、室内でも車の中でも便利だという。白は清潔感があって気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/395013_10000656/1.1/'),
('plusiine-pet-water-bottle-350','チワワ','small',NULL,NULL,'車内でチワワに水を飲ませる用に購入。飲み残しはボトルへ戻せるので、水の捨て場所に困らなくなった。色もお気に入り。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/395013_10000656/1.1/'),
('plusiine-pet-water-bottle-350','シーズー',NULL,NULL,NULL,'色がシーズーの女の子にぴったりだと思って購入した。まだ使っていない段階の感想で、見た目はシンプルで使いやすそうと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/395013_10000656/1.1/'),
('gutto-pet-water-bottle',NULL,NULL,NULL,NULL,'折りたたみ式は容量が足りず、夏の散歩くらいにしか使えなかったので、大容量を探してこちらにした。飲み口が広く愛犬も飲みやすそう。ドッグランで満タンにしても、帰るころには約2cmぶん残っていたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/330654_10001118/1.1/'),
('gutto-pet-water-bottle',NULL,'small',NULL,NULL,'知人が使っているのを見て350mlを購入。これまでペットボトルと受け皿を別々に持ち歩いていたのが1つで済み、ストラップもあって持ちやすい。量はやや少なめだが、小型犬の1回の散歩には足りる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/330654_10001118/1.1/'),
('gutto-pet-water-bottle',NULL,NULL,NULL,NULL,'普段はケージのノズルからしか水を飲まず、1泊の入院中は一切飲まなかった犬のために散歩用として購入。最初は怖がって口をつけなかったが、何度も練習して飲めるようになった。余った水は戻せて、ロックすれば漏れにくい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/330654_10001118/1.1/'),
('gutto-pet-water-bottle',NULL,NULL,NULL,NULL,'ボタン1つで水が出て、飲み残しも戻せるので楽。ただ、飲み口が深くて幅が狭く、鼻の短い犬種には窮屈そうに見える。ボトル自体も太く、ドリンクホルダーには入らなかった。出口と飲み口をもう少し大きくしてほしいという要望。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/330654_10001118/1.1/'),
('gutto-pet-water-bottle',NULL,'large',NULL,NULL,'大型犬の長い散歩で、暑くなってきた途中に水分をとらせたくて購入。ボタンで簡単に水が出て、ほしかったサイズ感だったので大満足という。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/330654_10001118/1.1/'),
('gutto-pet-water-bottle',NULL,NULL,NULL,'multi','3匹の鼻ぺちゃの犬と暮らしていて、大きめのサイズを選んだ。今のところ量は足りているが、もっと暑くなれば足りなくなりそう。短頭種にはやや飲みにくそうとも感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/330654_10001118/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

WITH s(product_id,summary,source_review_id) AS (
VALUES
('wishsun-pet-water-bottle','ピンク色を選んだ。小柄な家の犬にちょうどよい大きさで、飲ませながら水を出せる仕組みに犬も少し驚いた様子だったという。','376048_10000101:20260428:46015188:o20260420:s5'),
('wishsun-pet-water-bottle','犬の散歩に欠かせず、ボトルを買い替えた。ボタンで水の出し入れができて助かると感じていて、注文から届くまでが早かった点にも触れている。','376048_10000101:20260311:a941892e:o20260306:s5'),
('wishsun-pet-water-bottle','犬を飼い始めた父への贈り物。使いやすいと喜んでもらえた、という短い報告。','376048_10000101:20260123:e06956d2:o20260116:s5'),
('wishsun-pet-water-bottle','小型犬の家にはサイズがちょうどよかった。飲まなかった水をボトルへ戻せるので、車での移動中も助かるという。梱包がしっかりしていて発送も早かった。','376048_10000101:20260110:e9aa8ad0:o20260106:s5'),
('wishsun-pet-water-bottle','暑い季節に他の飼い主が使っているのを見て、愛犬との外出には欠かせないと感じ、レビューも参考にして550mlを選んだ。長時間のお出かけで使う予定。','376048_10000101:20251218:f4efe439:o20251204:s5'),
('plusiine-pet-water-bottle-350','350mlの大きさが合っていて、飲み口の広さも小型犬にはちょうどよいと感じた。残った水をボトルに戻せるのも使いやすい点。','395013_10000656:20240625:57de7b30:o20240615:s5'),
('plusiine-pet-water-bottle-350','2本目の購入。トイプードルとの毎日の散歩や旅行に持っていく。飲みやすい形で使いやすいと評価している。','395013_10000656:20240814:2bca722b:o20240720:s5'),
('plusiine-pet-water-bottle-350','先代の犬を見送ったあとに迎えた子犬のために購入。出した水を戻せるところが決め手で、室内でも車の中でも便利だという。白は清潔感があって気に入っている。','395013_10000656:20240106:95ab0b7b:o20231206:s5'),
('plusiine-pet-water-bottle-350','車内でチワワに水を飲ませる用に購入。飲み残しはボトルへ戻せるので、水の捨て場所に困らなくなった。色もお気に入り。','395013_10000656:20240702:482b8f69:o20240610:s5'),
('plusiine-pet-water-bottle-350','色がシーズーの女の子にぴったりだと思って購入した。まだ使っていない段階の感想で、見た目はシンプルで使いやすそうと書いている。','395013_10000656:20240530:482b8f69:o20240526:s5'),
('gutto-pet-water-bottle','折りたたみ式は容量が足りず、夏の散歩くらいにしか使えなかったので、大容量を探してこちらにした。飲み口が広く愛犬も飲みやすそう。ドッグランで満タンにしても、帰るころには約2cmぶん残っていたという。','330654_10001118:20221226:ece612da:o20221218:s5'),
('gutto-pet-water-bottle','知人が使っているのを見て350mlを購入。これまでペットボトルと受け皿を別々に持ち歩いていたのが1つで済み、ストラップもあって持ちやすい。量はやや少なめだが、小型犬の1回の散歩には足りる。','330654_10001118:20240512:a2116483:o20240430:s4'),
('gutto-pet-water-bottle','普段はケージのノズルからしか水を飲まず、1泊の入院中は一切飲まなかった犬のために散歩用として購入。最初は怖がって口をつけなかったが、何度も練習して飲めるようになった。余った水は戻せて、ロックすれば漏れにくい。','330654_10001118:20230404:9e0a68f7:o20230325:s5'),
('gutto-pet-water-bottle','ボタン1つで水が出て、飲み残しも戻せるので楽。ただ、飲み口が深くて幅が狭く、鼻の短い犬種には窮屈そうに見える。ボトル自体も太く、ドリンクホルダーには入らなかった。出口と飲み口をもう少し大きくしてほしいという要望。','330654_10001118:20230330:482b8f69:o20230326:s4'),
('gutto-pet-water-bottle','大型犬の長い散歩で、暑くなってきた途中に水分をとらせたくて購入。ボタンで簡単に水が出て、ほしかったサイズ感だったので大満足という。','330654_10001118:20230310:21c9cf02:o20230304:s5'),
('gutto-pet-water-bottle','3匹の鼻ぺちゃの犬と暮らしていて、大きめのサイズを選んだ。今のところ量は足りているが、もっと暑くなれば足りなくなりそう。短頭種にはやや飲みにくそうとも感じている。','330654_10001118:20230628:c9ef233b:o20230318:s4')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);
