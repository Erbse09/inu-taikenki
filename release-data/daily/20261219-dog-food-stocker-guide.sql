-- 毎日小記事（2026-12-19）：犬のフードストッカー（保存容器）の選び方（/dog-food-stocker-guide）
-- 変更理由：小記事の商品3件と、楽天市場の公開購入者レビュー18件の要約を追加する（追加のみ）。新カテゴリ dog-food-stocker。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁）。
-- 犬の判定：本文に犬・愛犬・ドッグフード・犬種名などがある投稿だけ。猫・種類の記載なし（「ペット」「フード」のみ）の投稿は使わない。
-- 想定追加件数：products 3 / reviews 18 / review_sources 18。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。
-- 注意：楽天のレビューは全件に「さらに表示」があり、展開後の続きは取得ツールで読めない。表示された本文が文として完結している投稿だけを要約した（運営者の判断は未決）。
-- 山崎実業の2商品は、販売ページに「2026年2月にtowerからnooksへ名称変更」とあり、2022〜2025年の投稿は旧名称の時期のもの。
-- 適用済み（2026-12-19・Cloudflare接続のD1クエリでINSERTのみ）：reviews 3,506（最大ID 3556）→3,524（3574）、products 295→298、review_sources 1,911→1,929。ID3556以下は件数3,506・要約の合計文字数211,913で前後一致。新しい18件は全件に出典1件、出典なし0・重複0。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('inumeshi-dog-food-container-15kg', 'INUMESHI ドッグフード大容量コンテナ 15kg（ブリーダーパック対応）', 'dog-food-stocker', 'https://www.amazon.co.jp/s?k=%E3%83%89%E3%83%83%E3%82%B0%E3%83%95%E3%83%BC%E3%83%89%E5%A4%A7%E5%AE%B9%E9%87%8F%E3%82%B3%E3%83%B3%E3%83%86%E3%83%8A+%E3%83%95%E3%83%BC%E3%83%89%E3%82%B9%E3%83%88%E3%83%83%E3%82%AB%E3%83%BC+15kg+%E3%83%96%E3%83%AA%E3%83%BC%E3%83%80%E3%83%BC%E3%83%91%E3%83%83%E3%82%AF&tag=100things-22', 1),
('nooks-pet-food-stocker-12kg', '山崎実業 nooks 密閉ペットフードストッカー 12kg 計量カップ付', 'dog-food-stocker', 'https://www.amazon.co.jp/s?k=%E5%B1%B1%E5%B4%8E%E5%AE%9F%E6%A5%AD+nooks+%E5%AF%86%E9%96%89%E3%83%9A%E3%83%83%E3%83%88%E3%83%95%E3%83%BC%E3%83%89%E3%82%B9%E3%83%88%E3%83%83%E3%82%AB%E3%83%BC+12kg+%E8%A8%88%E9%87%8F%E3%82%AB%E3%83%83%E3%83%97%E4%BB%98&tag=100things-22', 1),
('nooks-pet-food-stocker-1-5kg', '山崎実業 nooks 密閉ペットフードストッカー 1.5kg 計量カップ付', 'dog-food-stocker', 'https://www.amazon.co.jp/s?k=%E5%B1%B1%E5%B4%8E%E5%AE%9F%E6%A5%AD+nooks+%E5%AF%86%E9%96%89%E3%83%9A%E3%83%83%E3%83%88%E3%83%95%E3%83%BC%E3%83%89%E3%82%B9%E3%83%88%E3%83%83%E3%82%AB%E3%83%BC+1.5kg+%E8%A8%88%E9%87%8F%E3%82%AB%E3%83%83%E3%83%97%E4%BB%98&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('inumeshi-dog-food-container-15kg',NULL,NULL,NULL,NULL,'大型犬用フードの15kg袋が入りきらなかった。色と形は気に入ったものの、その点で星を1つ減らし、15kgが収まる大きさを望んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/241004_10295488/1.1/'),
('inumeshi-dog-food-container-15kg',NULL,NULL,NULL,'multi','犬7頭ぶんのフード用で、10kgは余裕で入る。ゴムパッキンがなく完全な密閉ではないが、紙袋のままよりは安心できるそう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/241004_10295488/1.1/'),
('inumeshi-dog-food-container-15kg','ラブラドール',NULL,NULL,'senior','壊れたストッカーの買い替え。高齢のラブラドール用フード（7.5kg）が袋ごと入り、1kgの袋も一緒に収まった。デザインのかわいさも気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/241004_10295488/1.1/'),
('inumeshi-dog-food-container-15kg',NULL,NULL,NULL,NULL,'15kgのフードがちょうど収まった。袋のカサカサ音がなくなり、犬のストレスが減ったと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/241004_10295488/1.1/'),
('inumeshi-dog-food-container-15kg','ボルゾイ',NULL,NULL,'mischief','ボルゾイ用に購入。ふたはやや硬めだが、いたずらをされなくなった。梱包が丁寧で届くのも早かった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/241004_10295488/1.1/'),
('inumeshi-dog-food-container-15kg',NULL,NULL,NULL,NULL,'大型犬用の15kgフードと一緒に購入。粒が大きく、袋から移しても全部は入らなかった。においは漏れず、見た目は気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/241004_10295488/1.1/'),
('nooks-pet-food-stocker-12kg',NULL,NULL,NULL,NULL,'6kgのドッグフードが袋ごと入った。キャスターで動かしやすく、計量カップも便利だと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227333_10015528/1.1/'),
('nooks-pet-food-stocker-12kg',NULL,NULL,NULL,NULL,'コストコの大袋ドッグフードを袋ごと収納。量が減るまでふたは閉まらないが、本人は気にしていない様子。キャスターで動かしやすい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227333_10015528/1.1/'),
('nooks-pet-food-stocker-12kg',NULL,'large',NULL,NULL,'大型犬を迎えて購入。12kgの袋は最初は入りきらないが、減りが早いので問題ないという。2種類のフードを混ぜるため、もう1個買うつもり。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227333_10015528/1.1/'),
('nooks-pet-food-stocker-12kg',NULL,NULL,NULL,NULL,'12kg入りのドッグフード保存用。キャスター付きで動かしやすく、袋のままより見た目がきれいになった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227333_10015528/1.1/'),
('nooks-pet-food-stocker-12kg',NULL,NULL,NULL,'multi','犬を多頭で飼っていてフードの量が多く、ジッパーのない袋だったため密閉できる容器を探した。パッキンがしっかりしている印象。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227333_10015528/1.1/'),
('nooks-pet-food-stocker-12kg',NULL,NULL,NULL,NULL,'愛犬のフード保存にちょうどよい大きさだった、という短い感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227333_10015528/1.1/'),
('nooks-pet-food-stocker-1-5kg',NULL,'small',NULL,NULL,'超小型犬のドライフードを入れるのにちょうどよい大きさ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/314396_10004514/1.1/'),
('nooks-pet-food-stocker-1-5kg',NULL,NULL,NULL,NULL,'1kgのドッグフードを入れて使用。発送が早く、使いやすいと感じた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/314396_10004514/1.1/'),
('nooks-pet-food-stocker-1-5kg',NULL,NULL,NULL,'puppy','子犬を迎えるために購入。いろいろなフードを試す予定で、1kg前後の袋が袋のまま入るのも助かるそう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/314396_10004514/1.1/'),
('nooks-pet-food-stocker-1-5kg',NULL,'medium',NULL,NULL,'中型犬用に購入し、大きさがぴったり。10kg入る別のストッカーは場所をとるので、こちらを手前に置いて使いたいと考えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/314396_10004514/1.1/'),
('nooks-pet-food-stocker-1-5kg','プードル','small',NULL,NULL,'トイプードルのフード入れに使っている。デザインと大きさ・形に満足。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/314396_10004514/1.1/'),
('nooks-pet-food-stocker-1-5kg',NULL,NULL,NULL,'mischief','前の容器は逆さにするとふたが開き、犬が開け方を覚えてしまった。これはふたがしっかり閉まり、1kg入りの袋にもちょうどよい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/314396_10004514/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

WITH s(product_id,summary,source_review_id) AS (
VALUES
('inumeshi-dog-food-container-15kg','大型犬用フードの15kg袋が入りきらなかった。色と形は気に入ったものの、その点で星を1つ減らし、15kgが収まる大きさを望んでいる。','241004_10295488:20220204:cdb44c22:o20220123:s4'),
('inumeshi-dog-food-container-15kg','犬7頭ぶんのフード用で、10kgは余裕で入る。ゴムパッキンがなく完全な密閉ではないが、紙袋のままよりは安心できるそう。','241004_10295488:20230107:3e433d57:o20221228:s5'),
('inumeshi-dog-food-container-15kg','壊れたストッカーの買い替え。高齢のラブラドール用フード（7.5kg）が袋ごと入り、1kgの袋も一緒に収まった。デザインのかわいさも気に入っている。','241004_10295488:20210811:482b8f69:o20210810:s5'),
('inumeshi-dog-food-container-15kg','15kgのフードがちょうど収まった。袋のカサカサ音がなくなり、犬のストレスが減ったと感じている。','241004_10295488:20221103:2458a9cf:o20221008:s5'),
('inumeshi-dog-food-container-15kg','ボルゾイ用に購入。ふたはやや硬めだが、いたずらをされなくなった。梱包が丁寧で届くのも早かった。','241004_10295488:20211025:430f0314:o20211015:s5'),
('inumeshi-dog-food-container-15kg','大型犬用の15kgフードと一緒に購入。粒が大きく、袋から移しても全部は入らなかった。においは漏れず、見た目は気に入っている。','241004_10295488:20210825:482b8f69:o20210822:s4'),
('nooks-pet-food-stocker-12kg','6kgのドッグフードが袋ごと入った。キャスターで動かしやすく、計量カップも便利だと感じている。','227333_10015528:20260601:482b8f69:o20260530:s5'),
('nooks-pet-food-stocker-12kg','コストコの大袋ドッグフードを袋ごと収納。量が減るまでふたは閉まらないが、本人は気にしていない様子。キャスターで動かしやすい。','227333_10015528:20260909:482b8f69:o20260620:s5'),
('nooks-pet-food-stocker-12kg','大型犬を迎えて購入。12kgの袋は最初は入りきらないが、減りが早いので問題ないという。2種類のフードを混ぜるため、もう1個買うつもり。','227333_10015528:20260922:482b8f69:o20260416:s5'),
('nooks-pet-food-stocker-12kg','12kg入りのドッグフード保存用。キャスター付きで動かしやすく、袋のままより見た目がきれいになった。','227333_10015528:20251115:bf909005:o20251108:s4'),
('nooks-pet-food-stocker-12kg','犬を多頭で飼っていてフードの量が多く、ジッパーのない袋だったため密閉できる容器を探した。パッキンがしっかりしている印象。','227333_10015528:20251026:482b8f69:o20251022:s5'),
('nooks-pet-food-stocker-12kg','愛犬のフード保存にちょうどよい大きさだった、という短い感想。','227333_10015528:20251226:ce91d9db:o20251222:s5'),
('nooks-pet-food-stocker-1-5kg','超小型犬のドライフードを入れるのにちょうどよい大きさ。','314396_10004514:20250930:482b8f69:o20250920:s5'),
('nooks-pet-food-stocker-1-5kg','1kgのドッグフードを入れて使用。発送が早く、使いやすいと感じた。','314396_10004514:20240202:482b8f69:o20240130:s4'),
('nooks-pet-food-stocker-1-5kg','子犬を迎えるために購入。いろいろなフードを試す予定で、1kg前後の袋が袋のまま入るのも助かるそう。','314396_10004514:20241020:b029bcfc:o20241017:s5'),
('nooks-pet-food-stocker-1-5kg','中型犬用に購入し、大きさがぴったり。10kg入る別のストッカーは場所をとるので、こちらを手前に置いて使いたいと考えている。','314396_10004514:20240910:482b8f69:o20240908:s5'),
('nooks-pet-food-stocker-1-5kg','トイプードルのフード入れに使っている。デザインと大きさ・形に満足。','314396_10004514:20240206:482b8f69:o20240204:s5'),
('nooks-pet-food-stocker-1-5kg','前の容器は逆さにするとふたが開き、犬が開け方を覚えてしまった。これはふたがしっかり閉まり、1kg入りの袋にもちょうどよい。','314396_10004514:20220130:af8ccb5a:o20220109:s5')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);
