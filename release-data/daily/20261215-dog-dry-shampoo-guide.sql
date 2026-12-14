-- 毎日小記事（2026-12-15）：水のいらないシャンプー（/dog-dry-shampoo-guide）
-- 変更理由：小記事の商品3件と、楽天市場の公開購入者レビュー18件の要約を追加する（追加のみ）。新カテゴリ dog-dry-shampoo。
-- 出典：各商品の楽天市場レビュー一覧の最初のページ。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁）。
-- 犬の判定：本文か見出しに犬・愛犬・わんこ・犬種名がある投稿だけ。
-- 想定追加件数：products 3 / reviews 18 / review_sources 18。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。
-- 適用前後：reviews 3,367（最大ID 3417）→3,385（3435）、products 278（商品3件は直前の回の1文で投入済み）、review_sources 1,772→1,790（Cloudflare接続のD1クエリでINSERTのみ）。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('onenyan-dry-shampoo-200', 'OneNyan ドライシャンプー 犬用 200ml（泡タイプ）', 'dog-dry-shampoo', 'https://www.amazon.co.jp/s?k=OneNyan+%E3%83%89%E3%83%A9%E3%82%A4%E3%82%B7%E3%83%A3%E3%83%B3%E3%83%97%E3%83%BC+%E7%8A%AC%E7%94%A8+200ml&tag=100things-22', 1),
('moremotto-foamy-dry-300', 'MOREMOTTO フォーミードライシャンプー 300ml（泡タイプ）', 'dog-dry-shampoo', 'https://www.amazon.co.jp/s?k=MOREMOTTO+%E3%83%95%E3%82%A9%E3%83%BC%E3%83%9F%E3%83%BC%E3%83%89%E3%83%A9%E3%82%A4%E3%82%B7%E3%83%A3%E3%83%B3%E3%83%97%E3%83%BC+%E7%8A%AC+300ml&tag=100things-22', 1),
('petlab-grooming-spray-300', 'Petlab 犬猫兼用グルーミングスプレー 300ml（ミストタイプ）', 'dog-dry-shampoo', 'https://www.amazon.co.jp/s?k=Petlab+%E3%83%9A%E3%83%88%E3%83%A9%E3%83%9C+%E7%8A%AC%E7%8C%AB%E5%85%BC%E7%94%A8+%E3%82%B0%E3%83%AB%E3%83%BC%E3%83%9F%E3%83%B3%E3%82%B0%E3%82%B9%E3%83%97%E3%83%AC%E3%83%BC+300ml&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('onenyan-dry-shampoo-200','秋田犬','large',NULL,'senior','水が苦手で肌も弱い、友人の高齢の秋田犬に使った。拭き取りまで楽に進んだ一方、長く洗っていない大型犬には1本では足りなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/'),
('onenyan-dry-shampoo-200',NULL,'large','long',NULL,'介護中の大きな長毛の子の、股まわりの黄ばみが気になって取り寄せた。手早く使えて便利。香りはローズを選んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/'),
('onenyan-dry-shampoo-200','トイプードル',NULL,NULL,'senior','18歳のトイプードルの介護で、ごはんやトイレの後に毎回使っている。においがなく、ふわっと仕上がるのでまた頼むつもり。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/'),
('onenyan-dry-shampoo-200',NULL,NULL,NULL,'senior skin','皮膚がデリケートな18歳の子のために、成分を見比べて選んだ。使ったのはまだ1回で、今のところ困ったことは起きていない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/'),
('onenyan-dry-shampoo-200',NULL,NULL,NULL,'senior','足腰が弱り、立たせて洗うのが難しくなった子のために購入。トリミング店でも使われる品を家で使えるが、機嫌のいいときでないと怒られるそう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/'),
('onenyan-dry-shampoo-200','ラブラドール',NULL,NULL,'senior','親戚の家の年をとったラブラドール用。お風呂が体の負担になるため選び、使った後にブラシをかけると、気になっていたにおいが取れた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/'),
('moremotto-foamy-dry-300','チワワ',NULL,'long',NULL,'月1回のトリミングが近づくと耳まわりがべたつくので購入。汚れ落ちは見た目では分からないものの、乾く前は毛が縮れた感じでも、乾くとふわふわになった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/'),
('moremotto-foamy-dry-300','柴犬',NULL,NULL,'senior','ブラッシングが苦手で、サロンに連れて行くのも大変になった17歳の柴犬に。使い始めて日は浅いが、体の負担が少なくて済むのは良い点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/'),
('moremotto-foamy-dry-300',NULL,NULL,NULL,NULL,'毎月のトリミングに行けなくなって購入。泡は嫌がらないものの、何度もタオルで拭くうちに疲れてしまうので、次は体を分けて手入れする考え。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/'),
('moremotto-foamy-dry-300',NULL,NULL,NULL,NULL,'じっとしていられない子で丁寧には仕上げられないが、毛につやが出た。出てきた泡を食べようとするため、使い方に工夫が必要。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/'),
('moremotto-foamy-dry-300',NULL,NULL,NULL,'senior','座ったままおしっこをするので、汚れとにおいが付きやすい。部分的に洗うには役立つが、全身にも使えたらもっとよい、という注文も。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/'),
('moremotto-foamy-dry-300',NULL,NULL,NULL,'paw','散歩やドッグランで泥だらけになる足に使用。泡あたりがやさしく扱いやすいうえ、犬がなめないのも安心できる点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/'),
('petlab-grooming-spray-300','ポメラニアン',NULL,NULL,'mat','人工的な香りが苦手で無香料を探していた。毛量の多いポメラニアンの下毛のからみや毛玉がほどけ、手入れがしやすくなった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/'),
('petlab-grooming-spray-300','トイプードル',NULL,NULL,NULL,'ひと吹きしてからスリッカー（細いピンが並ぶブラシ）でとかしたら、以前より静電気が落ち着き、ふわっとした気がする。今後も続ける予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/'),
('petlab-grooming-spray-300','シーズー',NULL,NULL,'mat','耳の後ろの毛玉に1週間使用。できて間もないものはほぐれたが、固くなったものには歯が立たなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/'),
('petlab-grooming-spray-300','シェットランド・シープドッグ、コーギー',NULL,NULL,'multi','実家の長毛のシェルティは手ざわりがさらさらに。コーギーと合わせて、ブラッシング中はどちらも気持ちよさそうにしていた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/'),
('petlab-grooming-spray-300','ビションフリーゼ',NULL,NULL,'multi mat','毛玉に手こずっていた2頭。吹いてからとかすと毛玉が取れやすくなり、からみにくくもなった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/'),
('petlab-grooming-spray-300',NULL,NULL,NULL,NULL,'おなかを押して排尿を手伝っている子の、おしりの清潔ケアに使う。ノズルを下に向ける姿勢でも勢いよく出るのが助かる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/')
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
('onenyan-dry-shampoo-200','水が苦手で肌も弱い、友人の高齢の秋田犬に使った。拭き取りまで楽に進んだ一方、長く洗っていない大型犬には1本では足りなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/','rakuten','237642_10000573:20260813:5a090196:o20260621:s5'),
('onenyan-dry-shampoo-200','介護中の大きな長毛の子の、股まわりの黄ばみが気になって取り寄せた。手早く使えて便利。香りはローズを選んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/','rakuten','237642_10000573:20261015:2f5c4947:o20260922:s5'),
('onenyan-dry-shampoo-200','18歳のトイプードルの介護で、ごはんやトイレの後に毎回使っている。においがなく、ふわっと仕上がるのでまた頼むつもり。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/','rakuten','237642_10000573:20260915:482b8f69:o20260726:s5'),
('onenyan-dry-shampoo-200','皮膚がデリケートな18歳の子のために、成分を見比べて選んだ。使ったのはまだ1回で、今のところ困ったことは起きていない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/','rakuten','237642_10000573:20260808:482b8f69:o20260804:s4'),
('onenyan-dry-shampoo-200','足腰が弱り、立たせて洗うのが難しくなった子のために購入。トリミング店でも使われる品を家で使えるが、機嫌のいいときでないと怒られるそう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/','rakuten','237642_10000573:20251204:abd1d8e5:o20251116:s4'),
('onenyan-dry-shampoo-200','親戚の家の年をとったラブラドール用。お風呂が体の負担になるため選び、使った後にブラシをかけると、気になっていたにおいが取れた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/237642_10000573/1.1/','rakuten','237642_10000573:20240415:5f864a2c:o20240408:s5'),
('moremotto-foamy-dry-300','月1回のトリミングが近づくと耳まわりがべたつくので購入。汚れ落ちは見た目では分からないものの、乾く前は毛が縮れた感じでも、乾くとふわふわになった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/','rakuten','410147_10000012:20261012:482b8f69:o20261011:s5'),
('moremotto-foamy-dry-300','ブラッシングが苦手で、サロンに連れて行くのも大変になった17歳の柴犬に。使い始めて日は浅いが、体の負担が少なくて済むのは良い点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/','rakuten','410147_10000012:20260616:12b3e199:o20260609:s4'),
('moremotto-foamy-dry-300','毎月のトリミングに行けなくなって購入。泡は嫌がらないものの、何度もタオルで拭くうちに疲れてしまうので、次は体を分けて手入れする考え。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/','rakuten','410147_10000012:20260805:482b8f69:o20260803:s4'),
('moremotto-foamy-dry-300','じっとしていられない子で丁寧には仕上げられないが、毛につやが出た。出てきた泡を食べようとするため、使い方に工夫が必要。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/','rakuten','410147_10000012:20260702:0bc6664d:o20260615:s4'),
('moremotto-foamy-dry-300','座ったままおしっこをするので、汚れとにおいが付きやすい。部分的に洗うには役立つが、全身にも使えたらもっとよい、という注文も。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/','rakuten','410147_10000012:20260707:d4f9a143:o20260705:s4'),
('moremotto-foamy-dry-300','散歩やドッグランで泥だらけになる足に使用。泡あたりがやさしく扱いやすいうえ、犬がなめないのも安心できる点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000012/1.1/','rakuten','410147_10000012:20260713:7a989652:o20260705:s5'),
('petlab-grooming-spray-300','人工的な香りが苦手で無香料を探していた。毛量の多いポメラニアンの下毛のからみや毛玉がほどけ、手入れがしやすくなった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/','rakuten','408138_10000022:20260315:1faf729e:o20260312:s5'),
('petlab-grooming-spray-300','ひと吹きしてからスリッカー（細いピンが並ぶブラシ）でとかしたら、以前より静電気が落ち着き、ふわっとした気がする。今後も続ける予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/','rakuten','408138_10000022:20260225:2e80af9e:o20260221:s4'),
('petlab-grooming-spray-300','耳の後ろの毛玉に1週間使用。できて間もないものはほぐれたが、固くなったものには歯が立たなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/','rakuten','408138_10000022:20261009:faac339d:o20261004:s4'),
('petlab-grooming-spray-300','実家の長毛のシェルティは手ざわりがさらさらに。コーギーと合わせて、ブラッシング中はどちらも気持ちよさそうにしていた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/','rakuten','408138_10000022:20261004:c82f677f:o20260906:s5'),
('petlab-grooming-spray-300','毛玉に手こずっていた2頭。吹いてからとかすと毛玉が取れやすくなり、からみにくくもなった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/','rakuten','408138_10000022:20260812:482b8f69:o20260804:s5'),
('petlab-grooming-spray-300','おなかを押して排尿を手伝っている子の、おしりの清潔ケアに使う。ノズルを下に向ける姿勢でも勢いよく出るのが助かる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/408138_10000022/1.1/','rakuten','408138_10000022:20261019:066f81a1:o20261005:s5')
)
INSERT INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (
  SELECT 1 FROM review_sources x
  WHERE x.source_platform=s.source_platform AND x.source_review_id=s.source_review_id
);
