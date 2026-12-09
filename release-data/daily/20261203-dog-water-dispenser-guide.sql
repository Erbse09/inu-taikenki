-- 毎日小記事（2026-12-03）：犬の給水器（/dog-water-dispenser-guide）
-- 変更理由：小記事「犬の給水器の選び方」の商品3件と、楽天市場の公開購入者レビュー16件の要約を追加する（追加のみ）。
-- 出典：各商品の楽天市場レビュー一覧ページ1ページ目。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）16行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない。
-- 想定追加件数：products 3 / reviews 16 / review_sources 16。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：登録候補の16件すべて（100%）を別の取得で開き直して照合し、投稿日・星・注文日・表示名・内容の要点が一致した16件のみ登録。
--   除外2件：アイリスJ-200の1件（本文が商品の仕様と食い違う疑い）、リッチェルディッシュの1件（文末が省略記号で終わり完結を確認できず）。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が出典ページで読めた本文から作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('iris-auto-waterer-j200', 'アイリスオーヤマ 自動給水器 J-200（約2Lタンク）', 'dog-waterer', 'https://www.amazon.co.jp/s?k=%E3%82%A2%E3%82%A4%E3%83%AA%E3%82%B9%E3%82%AA%E3%83%BC%E3%83%A4%E3%83%9E+%E8%87%AA%E5%8B%95%E7%B5%A6%E6%B0%B4%E5%99%A8+J-200+%E7%8A%AC&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('richell-dog-water-dish-m', 'リッチェル ドッグウォーターディッシュ M（サークル・ケージ取付の受け皿式）', 'dog-waterer', 'https://www.amazon.co.jp/s?k=%E3%83%AA%E3%83%83%E3%83%81%E3%82%A7%E3%83%AB+%E3%83%89%E3%83%83%E3%82%B0%E3%82%A6%E3%82%A9%E3%83%BC%E3%82%BF%E3%83%BC%E3%83%87%E3%82%A3%E3%83%83%E3%82%B7%E3%83%A5+M+%E7%8A%AC&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('richell-n-water-nozzle-bottle', 'リッチェル 犬 給水ボトル Nウォーターノズル ボトル付', 'dog-waterer', 'https://www.amazon.co.jp/s?k=%E3%83%AA%E3%83%83%E3%83%81%E3%82%A7%E3%83%AB+%E7%B5%A6%E6%B0%B4%E3%83%9C%E3%83%88%E3%83%AB+N%E3%82%A6%E3%82%A9%E3%83%BC%E3%82%BF%E3%83%BC%E3%83%8E%E3%82%BA%E3%83%AB+%E3%83%9C%E3%83%88%E3%83%AB%E4%BB%98+%E7%8A%AC&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('iris-auto-waterer-j200',NULL,NULL,NULL,'quiet daily','留守中の水切れと停電への備えを考えて選んだ、2Lタンクの置き型。給水のたびに出る音には最初びっくりしたものの、しばらくすると気にならなくなった。タンクの内側を洗いにくいことは不満として挙げつつ、全体には満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10015015/1.1/'),
('iris-auto-waterer-j200',NULL,NULL,NULL,'multi-dog','2匹のワンちゃんの水切れが心配で購入。置いておけば足りなくなる不安が減った。満タンにするとかなり重くなるのは難点だが、しくみが単純なところを気に入っていて、2匹とも問題なく飲んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10015015/1.1/'),
('iris-auto-waterer-j200',NULL,NULL,NULL,'mischief','扱いは簡単で、2L入るため水が切れる不安は軽くなった。本体が大きいせいか、愛犬は最初かなり警戒したが、今は使ってくれている。タンクのふたが接着されていて全開にならず、内側の掃除がしにくい点が惜しい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10015015/1.1/'),
('iris-auto-waterer-j200','柴犬',NULL,NULL,'daily','フィルター代や手入れの手間がかかっていた以前の機種から乗り換えた柴犬の家。水をよく飲む犬だが、留守番のあいだも足りる量が入ると感じている。本体がやや大きめなのは気になる点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10015015/1.1/'),
('iris-auto-waterer-j200',NULL,'large',NULL,'daily','大型犬を迎えたら水の減る量が一気に増え、補充の回数を減らせて助かっている。以前はチワワ2匹と暮らしていた人の比較コメント。水を入れる口がもっと開けばさらによいと考え、その分だけ星を1つ減らした。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10015015/1.1/'),
('richell-dog-water-dish-m',NULL,NULL,NULL,'senior','目が見えにくくなったシニアの愛犬のために、色違いを買い足した。水の置き場所は分かっていても、実際には飲めていない様子で、色を替えても変化は感じられなかった。色の見分けやすさはあまり関係がないのかもしれない、という感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10028423/1.1/'),
('richell-dog-water-dish-m','チワワ',NULL,NULL,'daily','受け皿が思ったより大きくて少し驚いたが、チワワは喜んで水を飲んでいる。水漏れも飲みこぼしも出ていない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10028423/1.1/'),
('richell-dog-water-dish-m',NULL,NULL,NULL,'mischief','作りがしっかりしていて、ケージにも問題なく付き、お買い得だった。ただ、愛犬が受け皿の水で遊んでしまうため、受け皿のないタイプのほうが合っていたかもしれないと振り返る。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10028423/1.1/'),
('richell-dog-water-dish-m','柴犬',NULL,NULL,'mischief daily','ケージの中で器をひっくり返されないよう取り付けた。ペットボトルに汲み置きの水を使えるので、カルキ抜きの面でも便利。600mlのボトルなら問題なく付いた。一方で、強く押すと上下にずれることがあり、8kgの柴犬が1日にほぼ1L飲むことから、留守番に使うなら中型犬くらいまでが目安だと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10028423/1.1/'),
('richell-dog-water-dish-m',NULL,NULL,NULL,'scared quiet','以前使っていた舐めるタイプよりよく飲み、水が減ると自動で補われる点も気に入っている。ただ、臆病な犬なので、補給のときの「ゴボッ」という音に驚いて逃げてしまう。音が小さくなるよう改良してほしい、と希望している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10028423/1.1/'),
('richell-n-water-nozzle-bottle',NULL,NULL,NULL,'senior','目盛りで飲んだ量が分かるので、高齢の愛犬の健康管理に役立っている。発送が早かった点にも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/'),
('richell-n-water-nozzle-bottle',NULL,NULL,NULL,'daily','皿タイプの水飲みでは犬の周りがびしょびしょになったため、こちらへ変更。水もたっぷり入り、不便は感じていない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/'),
('richell-n-water-nozzle-bottle',NULL,NULL,NULL,'puppy','初めて犬を迎える家で、獣医師が勧めていたため安心して選んだ。子犬がちゃんと水を飲めているか不安だったが、目盛りで量を確かめられて気持ちが楽になった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/'),
('richell-n-water-nozzle-bottle',NULL,NULL,NULL,'daily','商品自体には満足しているが、うちの犬はまだ飲み方がうまくなく、あまり飲めていない。慣れてくるのを待ちながら、別の方法も併用している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/'),
('richell-n-water-nozzle-bottle',NULL,NULL,NULL,'puppy','先端の玉の動きが固く、子犬には飲めなかった。子犬には向かないと感じて星は3。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/'),
('richell-n-water-nozzle-bottle','柴犬',NULL,NULL,'puppy','目盛りと高さ調節は助かった。しかし、指で押すと水が勢いよく出るのに、犬が舐めると少ししか出ず、飲みたい量と出る量が合わなかった。のちにリッチェルのウォーターディッシュへ替えたところ、がぶ飲みするようになったと追記している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/')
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
('iris-auto-waterer-j200','留守中の水切れと停電への備えを考えて選んだ、2Lタンクの置き型。給水のたびに出る音には最初びっくりしたものの、しばらくすると気にならなくなった。タンクの内側を洗いにくいことは不満として挙げつつ、全体には満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10015015/1.1/','rakuten','201535_10015015:20260507:b8c65a03:o20260415:s4'),
('iris-auto-waterer-j200','2匹のワンちゃんの水切れが心配で購入。置いておけば足りなくなる不安が減った。満タンにするとかなり重くなるのは難点だが、しくみが単純なところを気に入っていて、2匹とも問題なく飲んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10015015/1.1/','rakuten','201535_10015015:20251018:c852ce32:o20250720:s5'),
('iris-auto-waterer-j200','扱いは簡単で、2L入るため水が切れる不安は軽くなった。本体が大きいせいか、愛犬は最初かなり警戒したが、今は使ってくれている。タンクのふたが接着されていて全開にならず、内側の掃除がしにくい点が惜しい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10015015/1.1/','rakuten','201535_10015015:20250727:f705a57b:o20250714:s4'),
('iris-auto-waterer-j200','フィルター代や手入れの手間がかかっていた以前の機種から乗り換えた柴犬の家。水をよく飲む犬だが、留守番のあいだも足りる量が入ると感じている。本体がやや大きめなのは気になる点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10015015/1.1/','rakuten','201535_10015015:20250514:482b8f69:o20250505:s4'),
('iris-auto-waterer-j200','大型犬を迎えたら水の減る量が一気に増え、補充の回数を減らせて助かっている。以前はチワワ2匹と暮らしていた人の比較コメント。水を入れる口がもっと開けばさらによいと考え、その分だけ星を1つ減らした。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10015015/1.1/','rakuten','201535_10015015:20250317:9435e217:o20250305:s4'),
('richell-dog-water-dish-m','目が見えにくくなったシニアの愛犬のために、色違いを買い足した。水の置き場所は分かっていても、実際には飲めていない様子で、色を替えても変化は感じられなかった。色の見分けやすさはあまり関係がないのかもしれない、という感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10028423/1.1/','rakuten','201535_10028423:20260523:ae16ae1e:o20260511:s4'),
('richell-dog-water-dish-m','受け皿が思ったより大きくて少し驚いたが、チワワは喜んで水を飲んでいる。水漏れも飲みこぼしも出ていない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10028423/1.1/','rakuten','201535_10028423:20260730:810c67b1:o20260727:s5'),
('richell-dog-water-dish-m','作りがしっかりしていて、ケージにも問題なく付き、お買い得だった。ただ、愛犬が受け皿の水で遊んでしまうため、受け皿のないタイプのほうが合っていたかもしれないと振り返る。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10028423/1.1/','rakuten','201535_10028423:20260331:ba66236b:o20260322:s5'),
('richell-dog-water-dish-m','ケージの中で器をひっくり返されないよう取り付けた。ペットボトルに汲み置きの水を使えるので、カルキ抜きの面でも便利。600mlのボトルなら問題なく付いた。一方で、強く押すと上下にずれることがあり、8kgの柴犬が1日にほぼ1L飲むことから、留守番に使うなら中型犬くらいまでが目安だと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10028423/1.1/','rakuten','201535_10028423:20250612:c25f9e40:o20250606:s5'),
('richell-dog-water-dish-m','以前使っていた舐めるタイプよりよく飲み、水が減ると自動で補われる点も気に入っている。ただ、臆病な犬なので、補給のときの「ゴボッ」という音に驚いて逃げてしまう。音が小さくなるよう改良してほしい、と希望している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10028423/1.1/','rakuten','201535_10028423:20250914:482b8f69:o20250907:s4'),
('richell-n-water-nozzle-bottle','目盛りで飲んだ量が分かるので、高齢の愛犬の健康管理に役立っている。発送が早かった点にも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/','rakuten','201535_10195978:20250811:482b8f69:o20250802:s5'),
('richell-n-water-nozzle-bottle','皿タイプの水飲みでは犬の周りがびしょびしょになったため、こちらへ変更。水もたっぷり入り、不便は感じていない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/','rakuten','201535_10195978:20250321:0c82e1f7:o20250309:s5'),
('richell-n-water-nozzle-bottle','初めて犬を迎える家で、獣医師が勧めていたため安心して選んだ。子犬がちゃんと水を飲めているか不安だったが、目盛りで量を確かめられて気持ちが楽になった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/','rakuten','201535_10195978:20241218:482b8f69:o20241210:s5'),
('richell-n-water-nozzle-bottle','商品自体には満足しているが、うちの犬はまだ飲み方がうまくなく、あまり飲めていない。慣れてくるのを待ちながら、別の方法も併用している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/','rakuten','201535_10195978:20241215:9627bf2e:o20241123:s5'),
('richell-n-water-nozzle-bottle','先端の玉の動きが固く、子犬には飲めなかった。子犬には向かないと感じて星は3。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/','rakuten','201535_10195978:20250811:0884afcc:o20250730:s3'),
('richell-n-water-nozzle-bottle','目盛りと高さ調節は助かった。しかし、指で押すと水が勢いよく出るのに、犬が舐めると少ししか出ず、飲みたい量と出る量が合わなかった。のちにリッチェルのウォーターディッシュへ替えたところ、がぶ飲みするようになったと追記している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10195978/1.1/','rakuten','201535_10195978:20250226:ed95b43f:o20250216:s3')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
