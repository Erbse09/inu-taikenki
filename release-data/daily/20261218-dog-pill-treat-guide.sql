-- 毎日小記事（2026-12-18）：犬の投薬補助おやつの選び方（/dog-pill-treat-guide）
-- 変更理由：小記事の商品3件と、楽天市場の公開購入者レビュー18件の要約を追加する（追加のみ）。新カテゴリ dog-pill-treat。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁）。
-- 犬の判定：本文に犬・愛犬・ワンコ・老犬・犬種名などがある投稿だけ。猫・種類の記載なしの投稿は使わない。
-- 想定追加件数：products 3 / reviews 18 / review_sources 18。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。
-- 注意：楽天のレビューは全件に「さらに表示」があり、展開後の続きは取得ツールで読めない。表示された本文が文として完結している投稿だけを要約した（運営者の判断は未決）。
-- 適用済み（2026-12-18・Cloudflare接続のD1クエリでINSERTのみ）：reviews 3,488（最大ID 3538）→3,506（3556）、products 292→295、review_sources 1,893→1,911。ID3520以下の要約の合計文字数209,214は前後一致。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('vetslabo-mediball', 'Vet''s Labo メディボール（投薬補助おやつ・犬猫用）', 'dog-pill-treat', 'https://www.amazon.co.jp/s?k=Vet%27s+Labo+%E3%83%A1%E3%83%87%E3%82%A3%E3%83%9C%E3%83%BC%E3%83%AB+%E7%8A%AC+%E6%8A%95%E8%96%AC%E8%A3%9C%E5%8A%A9&tag=100things-22', 1),
('okusuri-choudai-pouch', 'おくすりちょーだい パウチタイプ（10g×13本）', 'dog-pill-treat', 'https://www.amazon.co.jp/s?k=%E3%81%8A%E3%81%8F%E3%81%99%E3%82%8A%E3%81%A1%E3%82%87%E3%83%BC%E3%81%A0%E3%81%84+%E3%83%91%E3%82%A6%E3%83%81+%E7%8A%AC+%E6%8A%95%E8%96%AC%E8%A3%9C%E5%8A%A9&tag=100things-22', 1),
('petience-pe-petits-mineral', 'ペティエンス PE ペティッツ 投薬補助トリーツ ミネラルコントロール（犬用・32個入り）', 'dog-pill-treat', 'https://www.amazon.co.jp/s?k=%E3%83%9A%E3%83%86%E3%82%A3%E3%82%A8%E3%83%B3%E3%82%B9+PE+%E3%83%9A%E3%83%86%E3%82%A3%E3%83%83%E3%83%84+%E6%8A%95%E8%96%AC%E8%A3%9C%E5%8A%A9%E3%83%88%E3%83%AA%E3%83%BC%E3%83%84+%E3%83%9F%E3%83%8D%E3%83%A9%E3%83%AB%E3%82%B3%E3%83%B3%E3%83%88%E3%83%AD%E3%83%BC%E3%83%AB+%E7%8A%AC&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('vetslabo-mediball','ミニチュアダックスフンド',NULL,NULL,NULL,'薬を飲ませるのに苦労していたMダックス。カプセル3つのそれぞれに少しずつ付けて、1日2回あげている。粘りのあるさつまいも味をよく使い、いまは喜んで飲むという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/341620_10005340/1.1/'),
('vetslabo-mediball',NULL,NULL,NULL,'senior','毎日薬が欠かせない高齢の愛犬。前は飲ませるだけでひと苦労だったのが、これを使うと喜んで飲み込んでくれたそうで、続けて買う予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/341620_10005340/1.1/'),
('vetslabo-mediball',NULL,NULL,NULL,'senior','17歳の老犬に、朝と夕方に2個ずつの薬がある。その時間に欠かせない道具になっている、という短い報告。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/341620_10005340/1.1/'),
('vetslabo-mediball',NULL,NULL,NULL,NULL,'毎日の投薬がある犬と、3〜4年この品で過ごしてきた。家に切らせない存在だという一言。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/341620_10005340/1.1/'),
('vetslabo-mediball',NULL,NULL,NULL,NULL,'ゼリー型やほかの包むおやつは、においをかいで拒んだ犬が、これなら食べた。ビーフ味はぱさついて包みにくく、ささみ味に変更。1個に包めるのは錠剤2粒くらい。腎臓病の犬に原材料が合うのか心配で、星をひとつ引いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/341620_10005340/1.1/'),
('vetslabo-mediball',NULL,NULL,NULL,NULL,'肝臓の薬だけは嫌がる犬に、以前は焼き芋やパンで挟んでいた。これは柔らかく包みやすいので手間が減った。一方で、薬の多い子だと出費がかさむこと、開けたあとは常温で置けないことが弱点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/341620_10005340/1.1/'),
('okusuri-choudai-pouch',NULL,NULL,NULL,'senior','薬ぎらいの老犬用に買ってみた。ただ相手はなかなか頑固で、書いた時点でも投薬には抵抗され続けているとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/256849_10000722/1.1/'),
('okusuri-choudai-pouch',NULL,NULL,NULL,'senior','腎臓病になった高齢犬に、大きめの錠剤が出た。砕いても溶かしても嫌がったが、これ自体は喜んでなめる。水でのばすと口をつけず、指で錠剤を包む形にしたら飲めた。粘って最後までなめ取りにくいのが難点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/256849_10000722/1.1/'),
('okusuri-choudai-pouch',NULL,NULL,NULL,'senior','老犬に無理強いはしたくなくて、粉のサプリを水で溶き、スプーンからなめてもらっている。チーズ味がお気に入りで、今は犬のほうから寄ってくる。3回目の購入。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/256849_10000722/1.1/'),
('okusuri-choudai-pouch',NULL,NULL,NULL,NULL,'錠剤2つを、チーズ、肉、団子、包むタイプのおやつと試して連敗していた。これを指先で錠剤に塗りつけたら、犬は指まで舐めて食べきった。毎日の薬の時間が苦でなくなったそう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/256849_10000722/1.1/'),
('okusuri-choudai-pouch',NULL,NULL,NULL,'senior','16歳の犬。好きだった投薬用おやつから、ある日いきなり薬だけ吐き出すようになり、何を出しても疑われる事態に。これをいつものおやつに少し塗り足す使い方で、また食べてくれた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/256849_10000722/1.1/'),
('okusuri-choudai-pouch','チワワ',NULL,NULL,NULL,'心臓病で薬を休めない7歳のチワワ。粉にした薬を混ぜて出したら、はじめは拒まれた。歯茎にちょっと付けて味を覚えてもらうと、いまは皿から自分でなめるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/256849_10000722/1.1/'),
('petience-pe-petits-mineral',NULL,'small',NULL,NULL,'腎臓と心臓が悪い小型犬に。1粒を切り分けて使うので長く持つ。冷蔵庫に入れたら硬くなり、常温の保存に切り替えた。もう少し柔らかいほうが扱いやすい、という注文つき。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367973_10000549/1.1/'),
('petience-pe-petits-mineral',NULL,NULL,NULL,NULL,'2年前から錠剤の多い愛犬のためのリピート品。包めば喜んで食べる。ただし袋によって差があり、よく伸びるときと、硬くて包みにくいときがあるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367973_10000549/1.1/'),
('petience-pe-petits-mineral','ペキニーズ',NULL,NULL,NULL,'フードに混ぜると残す、薬だけよける、というペキニーズ。粘土のように量を変えられるので、粉と粒をまとめて1つに包む。おやつとして喜ぶわけではなく、水で少しぬらして喉のほうへ入れて飲ませている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367973_10000549/1.1/'),
('petience-pe-petits-mineral',NULL,NULL,NULL,'senior','尿石症と心臓病のある13歳の犬。ふやかしたごはんに混ぜると薬だけ残していたが、主治医に教わったこれは食べる。1個を3〜4つに分け、硬い季節は練るか電子レンジで10秒ほど。割安とは言えない、とも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367973_10000549/1.1/'),
('petience-pe-petits-mineral',NULL,NULL,NULL,NULL,'1回分の薬が多くて飲み渋っていた家から。のばしやすくて数をまとめて包め、出したらすぐ食べた。犬が感じていたはずのストレスを減らせてよかった、と振り返っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367973_10000549/1.1/'),
('petience-pe-petits-mineral',NULL,NULL,NULL,'senior','腎臓と肝臓の薬がある老犬で、アレルギー持ち。試したらフードと一緒に食べてくれた。1粒はやや大きいので薬に合わせてちぎる。飽きずに続いてほしい、というのが今の願い。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367973_10000549/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

WITH s(product_id,summary,source_review_id) AS (
VALUES
('vetslabo-mediball','薬を飲ませるのに苦労していたMダックス。カプセル3つのそれぞれに少しずつ付けて、1日2回あげている。粘りのあるさつまいも味をよく使い、いまは喜んで飲むという。','341620_10005340:20260629:482b8f69:o20260618:s5'),
('vetslabo-mediball','毎日薬が欠かせない高齢の愛犬。前は飲ませるだけでひと苦労だったのが、これを使うと喜んで飲み込んでくれたそうで、続けて買う予定。','341620_10005340:20261015:482b8f69:o20261012:s5'),
('vetslabo-mediball','17歳の老犬に、朝と夕方に2個ずつの薬がある。その時間に欠かせない道具になっている、という短い報告。','341620_10005340:20260426:56239034:o20260415:s5'),
('vetslabo-mediball','毎日の投薬がある犬と、3〜4年この品で過ごしてきた。家に切らせない存在だという一言。','341620_10005340:20250102:89f57e1e:o20241223:s4'),
('vetslabo-mediball','ゼリー型やほかの包むおやつは、においをかいで拒んだ犬が、これなら食べた。ビーフ味はぱさついて包みにくく、ささみ味に変更。1個に包めるのは錠剤2粒くらい。腎臓病の犬に原材料が合うのか心配で、星をひとつ引いている。','341620_10005340:20190929:482b8f69:o20190923:s4'),
('vetslabo-mediball','肝臓の薬だけは嫌がる犬に、以前は焼き芋やパンで挟んでいた。これは柔らかく包みやすいので手間が減った。一方で、薬の多い子だと出費がかさむこと、開けたあとは常温で置けないことが弱点。','341620_10005340:20221211:02636163:o20221205:s5'),
('okusuri-choudai-pouch','薬ぎらいの老犬用に買ってみた。ただ相手はなかなか頑固で、書いた時点でも投薬には抵抗され続けているとのこと。','256849_10000722:20220520:482b8f69:o20220511:s4'),
('okusuri-choudai-pouch','腎臓病になった高齢犬に、大きめの錠剤が出た。砕いても溶かしても嫌がったが、これ自体は喜んでなめる。水でのばすと口をつけず、指で錠剤を包む形にしたら飲めた。粘って最後までなめ取りにくいのが難点。','256849_10000722:20141010:2acfae72:o20141007:s4'),
('okusuri-choudai-pouch','老犬に無理強いはしたくなくて、粉のサプリを水で溶き、スプーンからなめてもらっている。チーズ味がお気に入りで、今は犬のほうから寄ってくる。3回目の購入。','256849_10000722:20231228:db782f93:o20231220:s5'),
('okusuri-choudai-pouch','錠剤2つを、チーズ、肉、団子、包むタイプのおやつと試して連敗していた。これを指先で錠剤に塗りつけたら、犬は指まで舐めて食べきった。毎日の薬の時間が苦でなくなったそう。','256849_10000722:20220815:abbb82fc:o20220801:s5'),
('okusuri-choudai-pouch','16歳の犬。好きだった投薬用おやつから、ある日いきなり薬だけ吐き出すようになり、何を出しても疑われる事態に。これをいつものおやつに少し塗り足す使い方で、また食べてくれた。','256849_10000722:20221212:1113a5dc:o20221209:s4'),
('okusuri-choudai-pouch','心臓病で薬を休めない7歳のチワワ。粉にした薬を混ぜて出したら、はじめは拒まれた。歯茎にちょっと付けて味を覚えてもらうと、いまは皿から自分でなめるという。','256849_10000722:20230531:f228d577:o20230522:s5'),
('petience-pe-petits-mineral','腎臓と心臓が悪い小型犬に。1粒を切り分けて使うので長く持つ。冷蔵庫に入れたら硬くなり、常温の保存に切り替えた。もう少し柔らかいほうが扱いやすい、という注文つき。','367973_10000549:20230531:f13701d0:o20230513:s4'),
('petience-pe-petits-mineral','2年前から錠剤の多い愛犬のためのリピート品。包めば喜んで食べる。ただし袋によって差があり、よく伸びるときと、硬くて包みにくいときがあるそうだ。','367973_10000549:20230518:191866eb:o20230502:s5'),
('petience-pe-petits-mineral','フードに混ぜると残す、薬だけよける、というペキニーズ。粘土のように量を変えられるので、粉と粒をまとめて1つに包む。おやつとして喜ぶわけではなく、水で少しぬらして喉のほうへ入れて飲ませている。','367973_10000549:20230118:416e8869:o20230116:s5'),
('petience-pe-petits-mineral','尿石症と心臓病のある13歳の犬。ふやかしたごはんに混ぜると薬だけ残していたが、主治医に教わったこれは食べる。1個を3〜4つに分け、硬い季節は練るか電子レンジで10秒ほど。割安とは言えない、とも書いている。','367973_10000549:20230513:482b8f69:o20230510:s5'),
('petience-pe-petits-mineral','1回分の薬が多くて飲み渋っていた家から。のばしやすくて数をまとめて包め、出したらすぐ食べた。犬が感じていたはずのストレスを減らせてよかった、と振り返っている。','367973_10000549:20230429:cfb8c6cb:o20230426:s5'),
('petience-pe-petits-mineral','腎臓と肝臓の薬がある老犬で、アレルギー持ち。試したらフードと一緒に食べてくれた。1粒はやや大きいので薬に合わせてちぎる。飽きずに続いてほしい、というのが今の願い。','367973_10000549:20240314:4ea78ed4:o20240310:s4')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);
