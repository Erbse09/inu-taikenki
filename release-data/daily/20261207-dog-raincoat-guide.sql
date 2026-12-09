-- 毎日小記事（2026-12-07）：犬のレインコート（/dog-raincoat-guide）
-- 変更理由：小記事「犬のレインコートの選び方」の商品3件と、楽天市場の公開購入者レビュー18件の要約を追加する（追加のみ）。新カテゴリ dog-raincoat。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目（iDog STORM REACT 全24件＝1ページで全件、袖なしポンチョ型 全376件・13ページ中の1ページ目、大型犬用フード付き 全23件＝1ページで全件）。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）18行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは「〇〇さん」の表示どおりの文字列のsha256先頭8桁）。
-- 犬の判定：本文に犬種名または体重があり、犬への使用が分かる投稿だけを対象にした（猫の投稿、犬の記載がない投稿、未使用の期待だけの投稿は除外）。
-- 想定追加件数：products 3 / reviews 18 / review_sources 18。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：登録候補18件すべて（100%）を、別の質問文で出典ページを開き直して照合。投稿日・星・注文日・表示名・犬種・体重・内容の要点が一致したものだけを登録（同じ取得ツールのため独立した手段ではない）。
--   読み取りによって出たり出なかったりした細部（年齢・性別・「細身」・音が苦手など）は要約から外した。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が出典ページで読めた本文から作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('idog-storm-react-rain-poncho', 'iDog STORM REACT イージーガードレインポンチョ（完全防水・撥水・簡単着脱）', 'dog-raincoat', 'https://www.amazon.co.jp/s?k=iDog+STORM+REACT+%E3%83%AC%E3%82%A4%E3%83%B3%E3%83%9D%E3%83%B3%E3%83%81%E3%83%A7+%E7%8A%AC&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('kcity-sleeveless-dog-raincoat', '袖なしポンチョ型の犬用レインコート（楽天 k-city 出品・マジックテープ留め）', 'dog-raincoat', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E3%83%AC%E3%82%A4%E3%83%B3%E3%82%B3%E3%83%BC%E3%83%88+%E8%A2%96%E3%81%AA%E3%81%97+%E3%83%9D%E3%83%B3%E3%83%81%E3%83%A7+%E3%83%9E%E3%82%B8%E3%83%83%E3%82%AF%E3%83%86%E3%83%BC%E3%83%97&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('kcity-large-dog-hooded-raincoat', 'フード付き・袖ありの大型犬用レインコート（楽天 k-city 出品・リード穴付き）', 'dog-raincoat', 'https://www.amazon.co.jp/s?k=%E5%A4%A7%E5%9E%8B%E7%8A%AC+%E3%83%AC%E3%82%A4%E3%83%B3%E3%82%B3%E3%83%BC%E3%83%88+%E3%83%95%E3%83%BC%E3%83%89%E4%BB%98%E3%81%8D+%E8%A2%96%E3%81%82%E3%82%8A+%E3%83%AA%E3%83%BC%E3%83%89%E7%A9%B4&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('idog-storm-react-rain-poncho','トイプードル','small',NULL,'travel','4.5kgのトイプードルにMサイズがぴったり。フードの大きさを調整できて、急な雨でも安心。旅行にも持っていくつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/'),
('idog-storm-react-rain-poncho','トイプードル','small',NULL,NULL,'5kgのトイプードル（男の子）にMサイズ。内側がメッシュで、嫌がらずに着てくれた。サイズ調整ができ、リード用の穴もあるのでハーネスと一緒に使えそうだと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/'),
('idog-storm-react-rain-poncho','柴犬',NULL,NULL,NULL,'生後7か月の柴犬にLサイズがちょうどよく、着せるのも楽だった。ただ頭のカバーを気にする様子があり、後ろ脚にかけるゴムは、ストレスを感じやすい子には要らないかもしれないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/'),
('idog-storm-react-rain-poncho','豆柴','small',NULL,NULL,'5.8kgの豆柴にMサイズ。着せやすく、犬も嫌がらなかった。一方で撥水性は弱めに感じたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/'),
('idog-storm-react-rain-poncho','ミニチュアピンシャー','small',NULL,NULL,'4kgのミニチュアピンシャーにDSサイズ。暑い時期でも涼しそうな見た目を探していて、色もサイズも気に入った。ただ、生地がシャカシャカと音を立てる点と、手持ちの別のレインウェアと比べて見劣りする点が気になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/'),
('idog-storm-react-rain-poncho','ペキニーズ','medium',NULL,NULL,'7.8kgのペキニーズにXLサイズ。小雨や雨上がりの散歩向きで、撥水加工のおかげで汚れにくく、マジックテープで体に合わせて調整できる。つば付きのデザインも気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/'),
('kcity-sleeveless-dog-raincoat','柴犬','medium',NULL,NULL,'8.5kgの柴犬にMサイズがちょうどよく、防寒にも使いたいという。背中のロゴが大きく、好みには合わなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/'),
('kcity-sleeveless-dog-raincoat','柴犬','medium',NULL,'size','7kgの柴犬にMサイズを選んだが大きすぎ、おなかを押さえる布が敏感な部分にこすれて痛がり、歩けなくなった。それ以来、着せようとすると逃げるようになったという。星は5と表示されているが、本文は不満の内容。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/'),
('kcity-sleeveless-dog-raincoat','マルプー','small',NULL,'size','3.5kgのマルプーにXSサイズ。サイズ表と他の人のレビューを見て選び、ぴったりだった。着せやすく、値段のわりにしっかりした作りだと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/'),
('kcity-sleeveless-dog-raincoat','ミニチュアシュナウザー','medium',NULL,'size','10kgのミニチュアシュナウザーにMサイズを選ぶと、着丈は合ったが胴まわりが届かず、首元だけ留めてマントのように着せている。Lにするとお尻まで隠れそうで迷っており、トリミング後に着られるかも気がかりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/'),
('kcity-sleeveless-dog-raincoat','柴犬ミックス','medium',NULL,NULL,'14kgの柴犬ミックスにXLサイズ。フードのない形なので、フードを嫌がる犬でも使いやすいと感じた。着丈はやや長めで少し大きいが、許容範囲とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/'),
('kcity-sleeveless-dog-raincoat','柴犬','medium',NULL,NULL,'8.5kgの柴犬にLサイズ。生地にハリがあってフィットし、しっぽまで覆えて、雨でも濡れなかった。裏地のフリースは春先にはちょうどよいが、真夏用に裏地を変えたタイプがほしいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/'),
('kcity-large-dog-hooded-raincoat','ゴールデンレトリバー','large',NULL,'size','40kgのゴールデンレトリバーに4XLサイズ。かわいくて丈夫で満足しているが、頭がフードに入りきらず、1サイズ大きいほうがよいか迷っている。胴まわりと首まわりは合っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/'),
('kcity-large-dog-hooded-raincoat','ミックス犬','large',NULL,NULL,'25kgのミックス犬に3XLサイズ。記載のとおりに測って選び、ちょうどよかった。雨の日に濡れずに歩けたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/'),
('kcity-large-dog-hooded-raincoat','コーギー','medium',NULL,NULL,'18kgのコーギーに3XL。大きめを選んだので着せ脱ぎがスムーズで、胴の長い体でもお尻まで隠れる。生地もしっかりしているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/'),
('kcity-large-dog-hooded-raincoat','柴犬',NULL,NULL,'size','柴犬の女の子に2XLを選んだが、とても大きく、胸まわりを最小にしても締まらなかった。生地が厚くて重く、暑いのか散歩で歩かなくなり、抱っこが必要になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/'),
('kcity-large-dog-hooded-raincoat','豆柴',NULL,NULL,'size','豆柴の女の子にLサイズを選んだが、かなり大きく、交換も難しいと判断して諦めた。生地が厚くて脱ぎ着が大変で、かさばる。夏には向かないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/'),
('kcity-large-dog-hooded-raincoat','シュナプー','medium',NULL,'size','胴まわり52cm・7kgのシュナプーにLサイズでは小さすぎ、買い直すことにした。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/')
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
('idog-storm-react-rain-poncho','4.5kgのトイプードルにMサイズがぴったり。フードの大きさを調整できて、急な雨でも安心。旅行にも持っていくつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/','rakuten','208496_10018195:20260113:482b8f69:o20251227:s5'),
('idog-storm-react-rain-poncho','5kgのトイプードル（男の子）にMサイズ。内側がメッシュで、嫌がらずに着てくれた。サイズ調整ができ、リード用の穴もあるのでハーネスと一緒に使えそうだと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/','rakuten','208496_10018195:20251028:482b8f69:o20251024:s5'),
('idog-storm-react-rain-poncho','生後7か月の柴犬にLサイズがちょうどよく、着せるのも楽だった。ただ頭のカバーを気にする様子があり、後ろ脚にかけるゴムは、ストレスを感じやすい子には要らないかもしれないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/','rakuten','208496_10018195:20250605:2d03b820:o20250507:s4'),
('idog-storm-react-rain-poncho','5.8kgの豆柴にMサイズ。着せやすく、犬も嫌がらなかった。一方で撥水性は弱めに感じたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/','rakuten','208496_10018195:20251029:f8fe9539:o20251004:s3'),
('idog-storm-react-rain-poncho','4kgのミニチュアピンシャーにDSサイズ。暑い時期でも涼しそうな見た目を探していて、色もサイズも気に入った。ただ、生地がシャカシャカと音を立てる点と、手持ちの別のレインウェアと比べて見劣りする点が気になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/','rakuten','208496_10018195:20241001:482b8f69:o20240922:s4'),
('idog-storm-react-rain-poncho','7.8kgのペキニーズにXLサイズ。小雨や雨上がりの散歩向きで、撥水加工のおかげで汚れにくく、マジックテープで体に合わせて調整できる。つば付きのデザインも気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/208496_10018195/1.1/','rakuten','208496_10018195:20221023:fecfc797:o20221020:s5'),
('kcity-sleeveless-dog-raincoat','8.5kgの柴犬にMサイズがちょうどよく、防寒にも使いたいという。背中のロゴが大きく、好みには合わなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/','rakuten','287212_10428421:20251226:482b8f69:o20251223:s4'),
('kcity-sleeveless-dog-raincoat','7kgの柴犬にMサイズを選んだが大きすぎ、おなかを押さえる布が敏感な部分にこすれて痛がり、歩けなくなった。それ以来、着せようとすると逃げるようになったという。星は5と表示されているが、本文は不満の内容。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/','rakuten','287212_10428421:20260916:7cb4bec5:o20260908:s5'),
('kcity-sleeveless-dog-raincoat','3.5kgのマルプーにXSサイズ。サイズ表と他の人のレビューを見て選び、ぴったりだった。着せやすく、値段のわりにしっかりした作りだと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/','rakuten','287212_10428421:20260624:796bb177:o20260622:s5'),
('kcity-sleeveless-dog-raincoat','10kgのミニチュアシュナウザーにMサイズを選ぶと、着丈は合ったが胴まわりが届かず、首元だけ留めてマントのように着せている。Lにするとお尻まで隠れそうで迷っており、トリミング後に着られるかも気がかりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/','rakuten','287212_10428421:20251221:482b8f69:o20251214:s4'),
('kcity-sleeveless-dog-raincoat','14kgの柴犬ミックスにXLサイズ。フードのない形なので、フードを嫌がる犬でも使いやすいと感じた。着丈はやや長めで少し大きいが、許容範囲とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/','rakuten','287212_10428421:20251213:116dfe94:o20251210:s4'),
('kcity-sleeveless-dog-raincoat','8.5kgの柴犬にLサイズ。生地にハリがあってフィットし、しっぽまで覆えて、雨でも濡れなかった。裏地のフリースは春先にはちょうどよいが、真夏用に裏地を変えたタイプがほしいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10428421/1.1/','rakuten','287212_10428421:20260410:482b8f69:o20260405:s5'),
('kcity-large-dog-hooded-raincoat','40kgのゴールデンレトリバーに4XLサイズ。かわいくて丈夫で満足しているが、頭がフードに入りきらず、1サイズ大きいほうがよいか迷っている。胴まわりと首まわりは合っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/','rakuten','287212_10437557:20261113:8dba353c:o20261112:s4'),
('kcity-large-dog-hooded-raincoat','25kgのミックス犬に3XLサイズ。記載のとおりに測って選び、ちょうどよかった。雨の日に濡れずに歩けたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/','rakuten','287212_10437557:20240328:482b8f69:o20240317:s5'),
('kcity-large-dog-hooded-raincoat','18kgのコーギーに3XL。大きめを選んだので着せ脱ぎがスムーズで、胴の長い体でもお尻まで隠れる。生地もしっかりしているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/','rakuten','287212_10437557:20230815:07863751:o20230810:s5'),
('kcity-large-dog-hooded-raincoat','柴犬の女の子に2XLを選んだが、とても大きく、胸まわりを最小にしても締まらなかった。生地が厚くて重く、暑いのか散歩で歩かなくなり、抱っこが必要になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/','rakuten','287212_10437557:20260916:482b8f69:o20260912:s1'),
('kcity-large-dog-hooded-raincoat','豆柴の女の子にLサイズを選んだが、かなり大きく、交換も難しいと判断して諦めた。生地が厚くて脱ぎ着が大変で、かさばる。夏には向かないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/','rakuten','287212_10437557:20260916:482b8f69:o20260912:s2'),
('kcity-large-dog-hooded-raincoat','胴まわり52cm・7kgのシュナプーにLサイズでは小さすぎ、買い直すことにした。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/287212_10437557/1.1/','rakuten','287212_10437557:20261128:343ecbf6:o20261124:s3')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
