-- 毎日小記事（2026-12-05）：犬の散歩のマナー用品（/dog-walk-manner-guide）
-- 変更理由：小記事「犬の散歩のマナー用品の選び方」の商品3件と、楽天市場の公開購入者レビュー14件の要約を追加する（追加のみ）。新カテゴリ dog-walk-manner。
-- 出典：各商品の楽天市場レビュー一覧ページ（いずれも1ページで全件表示）。おでかけボトルキャップ君は色違い（ピンク／ブルー）の2ページ。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）14行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは「〇〇さん」の表示どおりの文字列のsha256先頭8桁）。
-- 犬の判定：本文に 犬／愛犬／ワンちゃん／犬種名 か「散歩」がある投稿だけを対象にした（うんち処理・おしっこ流し用品のため「散歩」も犬の手がかりとして扱った）。
-- 想定追加件数：products 3 / reviews 14 / review_sources 14。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：登録候補16件すべて（100%）を別の取得（別の質問文）で開き直して照合し、投稿日・星・注文日・表示名・内容の要点が一致した14件のみ登録。
--   除外2件：ポイ太くんの2015/06/03の投稿（1回目は「愛犬」と読めたが2回目は「我が子」で犬の語がなく、食い違い）、同2022/08/26の投稿（本文に犬・散歩の語がない）。
--   一致した投稿でも、2回の読み取りの片方にしか出てこない細部（ブルー2014/08/08のシャワー口の記述、ブルー2012/12/10のペットボトルの水の記述、ブルー2015/06/18の犬の性別）は要約から外した。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が出典ページで読めた本文から作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('phoenix-poitakun-poop-bag', 'フェニックス・アインツェル ポイ太くん（紙と袋が一体のうんち処理袋）', 'dog-walk-manner', 'https://www.amazon.co.jp/s?k=%E3%83%95%E3%82%A7%E3%83%8B%E3%83%83%E3%82%AF%E3%82%B9+%E3%83%9D%E3%82%A4%E5%A4%AA%E3%81%8F%E3%82%93+%E3%81%86%E3%82%93%E3%81%A1+%E5%87%A6%E7%90%86%E8%A2%8B&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('nioi-byebye-bag-m-60', 'においバイバイ袋 Mサイズ 60枚（ねじって閉じる防臭袋）', 'dog-walk-manner', 'https://www.amazon.co.jp/s?k=%E3%81%AB%E3%81%8A%E3%81%84%E3%83%90%E3%82%A4%E3%83%90%E3%82%A4%E8%A2%8B+M%E3%82%B5%E3%82%A4%E3%82%BA&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('petan-odekake-bottle-cap', 'おでかけボトルキャップ君（ペットボトル用シャワー・給水キャップ）', 'dog-walk-manner', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E6%95%A3%E6%AD%A9+%E3%83%9A%E3%83%83%E3%83%88%E3%83%9C%E3%83%88%E3%83%AB+%E3%82%AD%E3%83%A3%E3%83%83%E3%83%97+%E3%82%B7%E3%83%A3%E3%83%AF%E3%83%BC+%E7%B5%A6%E6%B0%B4&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('phoenix-poitakun-poop-bag',NULL,NULL,NULL,'walk','散歩の途中でも家の中でも、さっと片付けられるところが重宝しているそうだ。使い勝手に満足して、次も同じものを買うと決めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000019/1.1/'),
('phoenix-poitakun-poop-bag','トイプードル',NULL,NULL,'walk puppy','トイプードルを迎えたのを機に、散歩中の排せつ物を処理するために買った。扱いやすく、後片付けが楽になったと満足している。ショップの対応の早さにも触れていた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000019/1.1/'),
('phoenix-poitakun-poop-bag',NULL,NULL,NULL,'walk','散歩には欠かせない道具として使っている。手早くスマートに片付けられ、手が汚れる心配がないのが安心だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000019/1.1/'),
('phoenix-poitakun-poop-bag',NULL,NULL,NULL,'walk','散歩後の後始末が面倒なのは分かっていたが、一度使ってみて手放せなくなり、続けて買うようになった。処理がずいぶん楽になったと振り返っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000019/1.1/'),
('nioi-byebye-bag-m-60',NULL,NULL,NULL,'walk odor','散歩で拾ってきた犬のうんちをこの袋に入れ、試しに玄関へ置いてみたところ、においはまったく感じなかった。驚いて、次も買うつもりでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367803_10000005/1.1/'),
('nioi-byebye-bag-m-60',NULL,NULL,NULL,'walk odor','散歩で出たうんちと、使用済みのトイレシートを入れる目的で初めて購入。口をひねるだけでにおいが漏れず、今は生ゴミにも使っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367803_10000005/1.1/'),
('nioi-byebye-bag-m-60',NULL,NULL,NULL,'odor','生ゴミと犬の汚物の両方に使い、どちらもにおわなかったとしてリピートを決めた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367803_10000005/1.1/'),
('nioi-byebye-bag-m-60',NULL,NULL,NULL,'odor toilet','暑くなって、犬がおしっこをしたシーツがゴミの日までににおうようになり購入。においが消え、口を縛らずにねじるだけで済む。ただシーツを何枚かためて捨てたいので、Lサイズの登場を待っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367803_10000005/1.1/'),
('petan-odekake-bottle-cap',NULL,NULL,NULL,'walk','愛犬の散歩に欠かせないほど気に入っている。キャップには満足しつつ、合わせて使うペットボトルにもおしゃれなものがあればうれしいと書いていた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000255/1.1/'),
('petan-odekake-bottle-cap',NULL,NULL,NULL,'walk travel','散歩中のおしっこを流す用途と、水を飲ませる用途の両方に使えると評価。車の中で水をあげるときにも便利で、夏の散歩に備えて用意した。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000255/1.1/'),
('petan-odekake-bottle-cap',NULL,NULL,NULL,'walk','マナーを守れて水も飲ませられる点は良いとしつつ、引っ張って開けるキャップが固め。散歩では軍手、冬は手袋をしているため、マーキングのたびに手袋を外すのが手間で、改良を望んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000256/1.1/'),
('petan-odekake-bottle-cap',NULL,NULL,NULL,'walk','愛犬の散歩用に購入。軽くて、どのペットボトルにも付けられるので使いやすいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000256/1.1/'),
('petan-odekake-bottle-cap',NULL,NULL,NULL,'walk','ふたの部分が器になるので、散歩中に水を飲ませるのに便利。暑い日の散歩で特に役に立ちそうだと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000256/1.1/'),
('petan-odekake-bottle-cap',NULL,NULL,NULL,'travel','外出のときに持っておくと便利だという。ワンちゃんも飲みこぼさずに水を飲めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000256/1.1/')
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
('phoenix-poitakun-poop-bag','散歩の途中でも家の中でも、さっと片付けられるところが重宝しているそうだ。使い勝手に満足して、次も同じものを買うと決めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000019/1.1/','rakuten','267834_10000019:20260127:ea1bbec7:o20260118:s5'),
('phoenix-poitakun-poop-bag','トイプードルを迎えたのを機に、散歩中の排せつ物を処理するために買った。扱いやすく、後片付けが楽になったと満足している。ショップの対応の早さにも触れていた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000019/1.1/','rakuten','267834_10000019:20170701:482b8f69:o20170625:s5'),
('phoenix-poitakun-poop-bag','散歩には欠かせない道具として使っている。手早くスマートに片付けられ、手が汚れる心配がないのが安心だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000019/1.1/','rakuten','267834_10000019:20140310:d51b939d:o20140306:s5'),
('phoenix-poitakun-poop-bag','散歩後の後始末が面倒なのは分かっていたが、一度使ってみて手放せなくなり、続けて買うようになった。処理がずいぶん楽になったと振り返っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000019/1.1/','rakuten','267834_10000019:20120710:3e0e53a1:o20120706:s5'),
('nioi-byebye-bag-m-60','散歩で拾ってきた犬のうんちをこの袋に入れ、試しに玄関へ置いてみたところ、においはまったく感じなかった。驚いて、次も買うつもりでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367803_10000005/1.1/','rakuten','367803_10000005:20191213:482b8f69:o20191210:s5'),
('nioi-byebye-bag-m-60','散歩で出たうんちと、使用済みのトイレシートを入れる目的で初めて購入。口をひねるだけでにおいが漏れず、今は生ゴミにも使っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367803_10000005/1.1/','rakuten','367803_10000005:20191007:9b7d572f:o20191001:s5'),
('nioi-byebye-bag-m-60','生ゴミと犬の汚物の両方に使い、どちらもにおわなかったとしてリピートを決めた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367803_10000005/1.1/','rakuten','367803_10000005:20190530:12e7dc23:o20190515:s5'),
('nioi-byebye-bag-m-60','暑くなって、犬がおしっこをしたシーツがゴミの日までににおうようになり購入。においが消え、口を縛らずにねじるだけで済む。ただシーツを何枚かためて捨てたいので、Lサイズの登場を待っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/367803_10000005/1.1/','rakuten','367803_10000005:20190528:c7a794b5:o20190518:s5'),
('petan-odekake-bottle-cap','愛犬の散歩に欠かせないほど気に入っている。キャップには満足しつつ、合わせて使うペットボトルにもおしゃれなものがあればうれしいと書いていた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000255/1.1/','rakuten','267834_10000255:20160201:482b8f69:o20160124:s5'),
('petan-odekake-bottle-cap','散歩中のおしっこを流す用途と、水を飲ませる用途の両方に使えると評価。車の中で水をあげるときにも便利で、夏の散歩に備えて用意した。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000255/1.1/','rakuten','267834_10000255:20130514:e51ac502:o20130510:s5'),
('petan-odekake-bottle-cap','マナーを守れて水も飲ませられる点は良いとしつつ、引っ張って開けるキャップが固め。散歩では軍手、冬は手袋をしているため、マーキングのたびに手袋を外すのが手間で、改良を望んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000256/1.1/','rakuten','267834_10000256:20150618:3c3d3329:o20150616:s4'),
('petan-odekake-bottle-cap','愛犬の散歩用に購入。軽くて、どのペットボトルにも付けられるので使いやすいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000256/1.1/','rakuten','267834_10000256:20140808:482b8f69:o20140805:s5'),
('petan-odekake-bottle-cap','ふたの部分が器になるので、散歩中に水を飲ませるのに便利。暑い日の散歩で特に役に立ちそうだと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000256/1.1/','rakuten','267834_10000256:20140321:269e8437:o20140319:s5'),
('petan-odekake-bottle-cap','外出のときに持っておくと便利だという。ワンちゃんも飲みこぼさずに水を飲めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/267834_10000256/1.1/','rakuten','267834_10000256:20121210:607b92f0:o20121206:s4')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
