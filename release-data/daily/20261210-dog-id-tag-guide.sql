-- 毎日小記事（2026-12-10）：犬の迷子札・ネームタグ（/dog-id-tag-guide）
-- 変更理由：小記事「犬の迷子札・ネームタグの選び方」の商品4件と、楽天市場の公開購入者レビュー24件の要約を追加する（追加のみ）。新カテゴリ dog-id-tag。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目、および星1〜3の絞り込みページ（ウォッチッチ L 全235件、すず工房 全372件、てるべる maigo-2 全302件、てるべる 鑑札入れ 全305件）。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列のsha256先頭8桁。「購入者さん」は 482b8f69）。
-- 犬の判定：本文に犬・愛犬・小型犬などの語か犬種名がある投稿だけ（犬の記載がない投稿・猫の投稿・本文が途中で切れて見える投稿は除外）。
-- 想定追加件数：products 4 / reviews 24 / review_sources 24。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：全行を、別のURL表記で出典ページを開き直して投稿日・星・表示名・注文日・要点を照合し、一致したものだけ登録（同じ取得ツールを使うため、独立した手段ではない）。
-- 注意：出典ページの投稿には「さらに表示」の表示があり、本文が最後まで取れているかは取得ツールの回答（文が完結している）に依存する。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('watchicchi-name-tag-l', 'ウォッチッチ 名入れ迷子札 Lサイズ（ステンレス・シリコンゴム付き）', 'dog-id-tag', 'https://www.amazon.co.jp/s?k=%E8%BF%B7%E5%AD%90%E6%9C%AD+%E7%8A%AC+%E5%90%8D%E5%85%A5%E3%82%8C+%E3%83%8D%E3%83%BC%E3%83%A0%E3%82%BF%E3%82%B0+%E3%82%B7%E3%83%AA%E3%82%B3%E3%83%B3%E3%82%B4%E3%83%A0+%E9%A6%96%E8%BC%AA%E3%81%AB%E7%9B%B4%E6%8E%A5%E8%A3%85%E7%9D%80&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('suzukobo-leather-choker-id', 'すず工房 本革迷子札付きチョーカー Vol.2', 'dog-id-tag', 'https://www.amazon.co.jp/s?k=%E3%81%99%E3%81%9A%E5%B7%A5%E6%88%BF+%E8%BF%B7%E5%AD%90%E6%9C%AD%E4%BB%98%E3%81%8D%E3%83%81%E3%83%A7%E3%83%BC%E3%82%AB%E3%83%BC+%E7%8A%AC+%E6%9C%AC%E9%9D%A9&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('terubell-maigo2-collar', 'てるべる 迷子札付き革首輪 maigo-2', 'dog-id-tag', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E8%BF%B7%E5%AD%90%E6%9C%AD%E4%BB%98%E3%81%8D+%E9%9D%A9+%E9%A6%96%E8%BC%AA+%E3%81%A6%E3%82%8B%E3%81%B9%E3%82%8B&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('terubell-kansatsu-case', 'てるべる 革製 犬鑑札入れ（鑑札ケース）', 'dog-id-tag', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E9%91%91%E6%9C%AD%E3%82%B1%E3%83%BC%E3%82%B9+%E9%9D%A9+%E9%A6%96%E8%BC%AA%E7%94%A8+%E9%91%91%E6%9C%AD%E5%85%A5%E3%82%8C&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('watchicchi-name-tag-l',NULL,'large',NULL,NULL,'大型犬の首輪に着けた。手持ちのどの首輪にも合わせやすく、約3か月使っている。ただ1か月ほどでシリコンゴムが切れ、予備に替えてからは持ちこたえている。シルバー文字は見づらく、次は黒にしたいとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/'),
('watchicchi-name-tag-l',NULL,'medium',NULL,NULL,'中型犬のハーネスに取り付けた。ゴムがよく伸びて着けやすく、ハーネスの黒い部分に合わせて黒の本体を選んだ。電話番号は近くで見ないと目立たない、とも触れている。替えゴムだけ買える点も助かるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/'),
('watchicchi-name-tag-l','黒柴',NULL,NULL,NULL,'黒柴の首輪用に購入。ぶら下がるドッグタグより名前が分かりやすいと考えて選び、取り付けも簡単だったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/'),
('watchicchi-name-tag-l','柴犬',NULL,NULL,'size','柴犬の首輪は幅が約2cmあるため、Lサイズにして正解だった。値段のわりに品質がよいと感じ、ほかの子の分も作る予定だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/'),
('watchicchi-name-tag-l',NULL,'small',NULL,'size','黒地にシルバー文字の見た目は気に入ったものの、小型犬には大きすぎたのが残念、という感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/ev2/'),
('watchicchi-name-tag-l',NULL,NULL,NULL,NULL,'ぶら下げるタイプのタグをかじっていたワンちゃんのために購入。シルバー文字は彫りが浅く、光の角度を変えないと読めなかった。黒を選べばよかったかと振り返っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/ev1/'),
('suzukobo-leather-choker-id',NULL,NULL,NULL,NULL,'7歳の犬の買い替え。刻印が消えかけた前のものに代えた。デザインで選び、バックルのないタイプだと確かめずに注文したが、問題なく着けられ、軽さにも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/'),
('suzukobo-leather-choker-id','柴犬','medium',NULL,'multi','柴犬2頭（12kgと15kg）にMサイズ。ゆるめに着けても余裕があった。年に1回買い替えていて、今回が4回目。柄は飼い主も犬も気に入っているそうで、また買うつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/'),
('suzukobo-leather-choker-id','柴犬','medium',NULL,'size','18kgの柴犬にLサイズ。細くて軽く、革の迷子札もやわらかい。Mでもよかったかもしれず、次はMで長さを調整することを考えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/'),
('suzukobo-leather-choker-id',NULL,NULL,NULL,NULL,'前に使っていた他社の迷子札付き首輪は硬めだった。これに替えるとやわらかく軽く、犬も気にしていない様子だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/'),
('suzukobo-leather-choker-id','トイプードル','small',NULL,'puppy','生後5か月・2kgのトイプードルにSSサイズ。大きいかと心配したが、長さを調整してぴったりだった。発送を早めてもらい、希望の日に間に合ったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/'),
('suzukobo-leather-choker-id','ミニチュアダックスフンド',NULL,NULL,'puppy','子犬のころに買ったミニチュアダックスが、半年ほどで体重が約2倍に。サイズアップした2本目を購入し、季節ごとに買い足したい、という声。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/'),
('terubell-maigo2-collar','ヨークシャーテリア','small',NULL,NULL,'2.6kg・首回り19cmのヨーキーに19〜25cmのサイズ。前に買った迷子札付き首輪は重すぎたが、こちらは約半分の重さで違和感がなさそう。名前と電話番号の文字も読みやすいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/'),
('terubell-maigo2-collar','トイプードル','small',NULL,NULL,'1.6kgのトイプードルに15〜21cmのサイズ。小型用を探したが、他社の金具は重くて見送った。こちらは軽く、首への負担が少ないと感じたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/'),
('terubell-maigo2-collar','トイプードル',NULL,'short',NULL,'首回り21cmで毛が短めのトイプードルに17〜23cm。外から2番目の穴でちょうどよかった。内側がつるつるの革なので毛がこすれて切れにくく、文字もくっきり読めるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/'),
('terubell-maigo2-collar','ヨークシャーテリア',NULL,NULL,'size','23〜29cmを選び、首回り23cmの子にはちょうどよく、20cmの子にはやや大きかった。抜ける様子はなく、次は一つ小さいサイズにするつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/'),
('terubell-maigo2-collar','ビーグル','medium',NULL,NULL,'10kgのビーグルに31〜37cm。幅広の首輪は重く感じていたため軽いチョーカー型にしたところ、首への負担が減った。色の組み合わせが選べ、Dカンに鑑札も付けられる点もよいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/'),
('terubell-maigo2-collar','ヨークシャーテリア','small',NULL,NULL,'2.5kgのヨーキー用。前のちりめん製チョーカーは緩んでかじられたため乗り換え、こちらは緩みにくくかじられにくかった。ただ重くて硬く感じ、就寝時の喉への圧迫が気になって、軽い布製のバックル式を検討している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/ev3/'),
('terubell-kansatsu-case',NULL,NULL,NULL,'puppy','噛み癖のある子犬に首輪用のプレートを噛まれたため、リードに付けて使っている。取り付けは手間がかかり、毎年付け替えるなら丸カンのほうが向くと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/'),
('terubell-kansatsu-case',NULL,'small',NULL,NULL,'色がかわいいと感じた。背が低い小型犬だとケースが床についてしまうので、リングを小さめのものに替えて使っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/'),
('terubell-kansatsu-case',NULL,'small',NULL,'puppy','首輪と揃う色がなく黄色を選んだ、小型犬のパピー（女の子）用。付け替えは大変で、毎年のことを考えると万人向けとは言いにくい。小型犬には大きめで、2日目に壊れたため、1歳を過ぎてから再挑戦するそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/'),
('terubell-kansatsu-case','トイプードル','small',NULL,NULL,'約6kgのトイプードル（首輪幅1.5cm）に使用。鑑札と狂犬病関係の札の2枚を入れたところ、以前3枚付けていたときの音や擦れがなくなり、犬の負担が減ったように感じるという。サイズ感とデザインにも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/'),
('terubell-kansatsu-case',NULL,NULL,NULL,'size','サイズが大きすぎ、犬が噛んですぐ使えなくなったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/ev1/'),
('terubell-kansatsu-case',NULL,'small',NULL,'size','犬の鑑札が入るかどうかだけを基準に、サイズを確かめずに買った。小型犬には大きすぎたので、小さいサイズがあればよいと要望している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/ev1/')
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
('watchicchi-name-tag-l','大型犬の首輪に着けた。手持ちのどの首輪にも合わせやすく、約3か月使っている。ただ1か月ほどでシリコンゴムが切れ、予備に替えてからは持ちこたえている。シルバー文字は見づらく、次は黒にしたいとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/','rakuten','306364_10000069:20250905:db688795:o20250516:s4'),
('watchicchi-name-tag-l','中型犬のハーネスに取り付けた。ゴムがよく伸びて着けやすく、ハーネスの黒い部分に合わせて黒の本体を選んだ。電話番号は近くで見ないと目立たない、とも触れている。替えゴムだけ買える点も助かるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/','rakuten','306364_10000069:20250414:482b8f69:o20250410:s5'),
('watchicchi-name-tag-l','黒柴の首輪用に購入。ぶら下がるドッグタグより名前が分かりやすいと考えて選び、取り付けも簡単だったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/','rakuten','306364_10000069:20250314:6e2f06b0:o20250102:s4'),
('watchicchi-name-tag-l','柴犬の首輪は幅が約2cmあるため、Lサイズにして正解だった。値段のわりに品質がよいと感じ、ほかの子の分も作る予定だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/','rakuten','306364_10000069:20250227:482b8f69:o20250219:s5'),
('watchicchi-name-tag-l','黒地にシルバー文字の見た目は気に入ったものの、小型犬には大きすぎたのが残念、という感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/ev2/','rakuten','306364_10000069:20220309:4b272621:o20220213:s2'),
('watchicchi-name-tag-l','ぶら下げるタイプのタグをかじっていたワンちゃんのために購入。シルバー文字は彫りが浅く、光の角度を変えないと読めなかった。黒を選べばよかったかと振り返っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/306364_10000069/1.1/ev1/','rakuten','306364_10000069:20200602:482b8f69:o20200530:s1'),
('suzukobo-leather-choker-id','7歳の犬の買い替え。刻印が消えかけた前のものに代えた。デザインで選び、バックルのないタイプだと確かめずに注文したが、問題なく着けられ、軽さにも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/','rakuten','278852_10001955:20261112:52d74706:o20261102:s5'),
('suzukobo-leather-choker-id','柴犬2頭（12kgと15kg）にMサイズ。ゆるめに着けても余裕があった。年に1回買い替えていて、今回が4回目。柄は飼い主も犬も気に入っているそうで、また買うつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/','rakuten','278852_10001955:20260704:301726b1:o20260625:s5'),
('suzukobo-leather-choker-id','18kgの柴犬にLサイズ。細くて軽く、革の迷子札もやわらかい。Mでもよかったかもしれず、次はMで長さを調整することを考えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/','rakuten','278852_10001955:20260516:2763a1c6:o20260429:s5'),
('suzukobo-leather-choker-id','前に使っていた他社の迷子札付き首輪は硬めだった。これに替えるとやわらかく軽く、犬も気にしていない様子だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/','rakuten','278852_10001955:20261006:88e74f37:o20260910:s5'),
('suzukobo-leather-choker-id','生後5か月・2kgのトイプードルにSSサイズ。大きいかと心配したが、長さを調整してぴったりだった。発送を早めてもらい、希望の日に間に合ったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/','rakuten','278852_10001955:20260716:482b8f69:o20260713:s5'),
('suzukobo-leather-choker-id','子犬のころに買ったミニチュアダックスが、半年ほどで体重が約2倍に。サイズアップした2本目を購入し、季節ごとに買い足したい、という声。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/278852_10001955/1.1/','rakuten','278852_10001955:20260524:482b8f69:o20260505:s5'),
('terubell-maigo2-collar','2.6kg・首回り19cmのヨーキーに19〜25cmのサイズ。前に買った迷子札付き首輪は重すぎたが、こちらは約半分の重さで違和感がなさそう。名前と電話番号の文字も読みやすいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/','rakuten','255000_10000095:20260101:24e0e539:o20251220:s5'),
('terubell-maigo2-collar','1.6kgのトイプードルに15〜21cmのサイズ。小型用を探したが、他社の金具は重くて見送った。こちらは軽く、首への負担が少ないと感じたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/','rakuten','255000_10000095:20260606:482b8f69:o20260525:s4'),
('terubell-maigo2-collar','首回り21cmで毛が短めのトイプードルに17〜23cm。外から2番目の穴でちょうどよかった。内側がつるつるの革なので毛がこすれて切れにくく、文字もくっきり読めるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/','rakuten','255000_10000095:20250930:2e352f26:o20250910:s5'),
('terubell-maigo2-collar','23〜29cmを選び、首回り23cmの子にはちょうどよく、20cmの子にはやや大きかった。抜ける様子はなく、次は一つ小さいサイズにするつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/','rakuten','255000_10000095:20251028:482b8f69:o20250826:s5'),
('terubell-maigo2-collar','10kgのビーグルに31〜37cm。幅広の首輪は重く感じていたため軽いチョーカー型にしたところ、首への負担が減った。色の組み合わせが選べ、Dカンに鑑札も付けられる点もよいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/','rakuten','255000_10000095:20250502:482b8f69:o20250429:s5'),
('terubell-maigo2-collar','2.5kgのヨーキー用。前のちりめん製チョーカーは緩んでかじられたため乗り換え、こちらは緩みにくくかじられにくかった。ただ重くて硬く感じ、就寝時の喉への圧迫が気になって、軽い布製のバックル式を検討している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000095/1.1/ev3/','rakuten','255000_10000095:20230427:482b8f69:o20230420:s3'),
('terubell-kansatsu-case','噛み癖のある子犬に首輪用のプレートを噛まれたため、リードに付けて使っている。取り付けは手間がかかり、毎年付け替えるなら丸カンのほうが向くと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/','rakuten','255000_10000041:20250716:d969b1bb:o20250707:s4'),
('terubell-kansatsu-case','色がかわいいと感じた。背が低い小型犬だとケースが床についてしまうので、リングを小さめのものに替えて使っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/','rakuten','255000_10000041:20250911:6a716893:o20250805:s5'),
('terubell-kansatsu-case','首輪と揃う色がなく黄色を選んだ、小型犬のパピー（女の子）用。付け替えは大変で、毎年のことを考えると万人向けとは言いにくい。小型犬には大きめで、2日目に壊れたため、1歳を過ぎてから再挑戦するそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/','rakuten','255000_10000041:20240421:482b8f69:o20240415:s5'),
('terubell-kansatsu-case','約6kgのトイプードル（首輪幅1.5cm）に使用。鑑札と狂犬病関係の札の2枚を入れたところ、以前3枚付けていたときの音や擦れがなくなり、犬の負担が減ったように感じるという。サイズ感とデザインにも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/','rakuten','255000_10000041:20230523:06cecc31:o20230420:s5'),
('terubell-kansatsu-case','サイズが大きすぎ、犬が噛んですぐ使えなくなったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/ev1/','rakuten','255000_10000041:20220610:482b8f69:o20220605:s1'),
('terubell-kansatsu-case','犬の鑑札が入るかどうかだけを基準に、サイズを確かめずに買った。小型犬には大きすぎたので、小さいサイズがあればよいと要望している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000041/1.1/ev1/','rakuten','255000_10000041:20201029:482b8f69:o20201017:s1')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
