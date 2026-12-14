-- 毎日小記事（2026-12-11）：犬用ペットカート（/dog-pet-cart-guide）
-- 変更理由：小記事「犬のペットカートの選び方」の商品4件と、楽天市場の公開購入者レビュー22件の要約を追加する（追加のみ）。新カテゴリ dog-pet-cart。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目、および並び順を変えたページ（/sort3/）の先頭30件（わおんにゃおん 全1,492件、LuckyNavi yj006 全76件、WEIMALL pt0033 全487件、LuckyNavi 3輪50kg 全196件）。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁。「購入者さん」は 482b8f69）。
-- 犬の判定：本文に犬・愛犬・小型犬などの語か犬種名がある投稿だけ（犬の記載がない投稿・猫の投稿・本文が途中で切れて見える投稿は除外）。
-- 想定追加件数：products 4 / reviews 22 / review_sources 22。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：候補24件すべてを、別のURL表記（/review/item/...）で出典ページを開き直して投稿日・星・表示名・注文日・要点を照合し、一致した22件だけ登録（星の数が食い違った1件と、本文が途中で切れて見えた1件は除外）。同じ取得ツールを使うため、独立した手段ではない。
-- 注意：出典ページの投稿には「さらに表示」の表示があり、本文が最後まで取れているかは取得ツールの回答（文が完結している）に依存する。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('waonyaon-pet-cart-4wheel', 'わおんにゃおん 軽量ペットカート 4輪（折りたたみ・Nextオンライン）', 'dog-pet-cart', 'https://www.amazon.co.jp/s?k=%E3%82%8F%E3%81%8A%E3%82%93%E3%81%AB%E3%82%83%E3%81%8A%E3%82%93+%E7%8A%AC%E3%82%AB%E3%83%BC%E3%83%88+%E3%83%9A%E3%83%83%E3%83%88%E3%83%90%E3%82%AE%E3%83%BC+4%E8%BC%AA+%E6%8A%98%E3%82%8A%E3%81%9F%E3%81%9F%E3%81%BF&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('luckynavi-pet-cart-yj006', 'LuckyNavi 軽量折畳分離式ペットカート 4輪（耐荷重15kg）', 'dog-pet-cart', 'https://www.amazon.co.jp/s?k=LuckyNavi+%E3%83%9A%E3%83%83%E3%83%88%E3%82%AB%E3%83%BC%E3%83%88+%E5%B0%8F%E5%9E%8B%E7%8A%AC+%E5%88%86%E9%9B%A2%E5%BC%8F+%E6%8A%98%E3%82%8A%E3%81%9F%E3%81%9F%E3%81%BF+4%E8%BC%AA+%E8%80%90%E8%8D%B7%E9%87%8D15kg&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('weimall-pet-cart-3way-pt0033', 'WEIMALL ペットカート 3way 分離式（耐荷重15kg）', 'dog-pet-cart', 'https://www.amazon.co.jp/s?k=WEIMALL+%E3%83%9A%E3%83%83%E3%83%88%E3%82%AB%E3%83%BC%E3%83%88+%E8%BB%BD%E9%87%8F+3way+%E6%8A%98%E3%82%8A%E3%81%9F%E3%81%9F%E3%81%BF+%E7%8A%AC%E3%82%AB%E3%83%BC%E3%83%88+%E8%80%90%E8%8D%B7%E9%87%8D15kg&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('luckynavi-pet-cart-3wheel-50kg', 'LuckyNavi 大径タイヤ 3輪ペットカート（分離式・耐荷重50kg）', 'dog-pet-cart', 'https://www.amazon.co.jp/s?k=LuckyNavi+%E3%83%9A%E3%83%83%E3%83%88%E3%82%AB%E3%83%BC%E3%83%88+%E5%A4%A7%E5%9E%8B%E7%8A%AC+%E5%A4%9A%E9%A0%AD+%E5%88%86%E9%9B%A2%E5%BC%8F+%E8%80%90%E8%8D%B7%E9%87%8D50kg+3%E8%BC%AA&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('waonyaon-pet-cart-4wheel','柴犬','medium',NULL,NULL,'柴犬（14kg）に使った。組み立てが簡単で、コットの高さがあるので安心感があるという。芝生でも押しやすい一方、コットの中に入り込んだ砂は掃除しにくいと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/'),
('waonyaon-pet-cart-4wheel','シェルティ','medium',NULL,NULL,'シェルティ（10kg）用。軽くて組み立てやすいが、前輪の固定のしかたが説明書だけでは分かりにくかった。シートベルトでの固定がやや弱く、犬が爪で開けようとするため、耐久性に不安を感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/'),
('waonyaon-pet-cart-4wheel','柴犬','medium',NULL,'senior','14歳の柴犬（9.3kg）との30分ほどの散歩に使っている。夏場は押すときに力がいるため、タオルを巻いて使っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/'),
('waonyaon-pet-cart-4wheel','雑種','small',NULL,'senior','18歳・8.6kgの雑種に、夏の散歩対策として購入した。移動中はコットのカバーを閉じて使う。折りたたむとコットの縁が開いてしまうため、固定できると便利、という提案もある。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/'),
('waonyaon-pet-cart-4wheel','ボーダーコリー','medium',NULL,NULL,'ボーダーコリー（12kg）で使用。胴の長い子に合う長さで、軽くコンパクトな点を評価している。ただ旅行中に犬が立ち上がって前に体重がかかると、カゴのマジックテープが外れてカゴがつぶれたといい、体重の軽い犬向きだとしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/sort3/'),
('waonyaon-pet-cart-4wheel','シェルティ','small',NULL,NULL,'夏のお出かけ用に、シェルティ（7kg）のために買った。価格と大きさには納得したが、組み立て説明書が分かりにくく、下の荷物入れのスナップの付け方がはっきりしなかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/sort3/'),
('luckynavi-pet-cart-yj006','チワワ','small',NULL,'scared','臆病で神経質なチワワ（2.5kg）の散歩用に買った。大きさは合っているが、前輪の片方のタイヤがはめにくく、改善してほしいと感じている。まだ使い始めたばかりという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000633/1.1/'),
('luckynavi-pet-cart-yj006','ダックス',NULL,NULL,NULL,'ダックス1匹で使用。色と軽さに満足している。長さにはあまり余裕がなく少しぎりぎりだが、1匹なら問題ないという。カゴを付けたまま畳めるとよい、という要望もある。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000633/1.1/'),
('luckynavi-pet-cart-yj006',NULL,NULL,NULL,'senior','17歳の老犬の散歩用に購入。家の中で試した限りでは問題なく、組み立てもとても簡単だった。屋外での走行はこれからで、疲れたときに乗せられることで、飼い主の負担も減りそうだと期待している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000633/1.1/'),
('luckynavi-pet-cart-yj006','トイプードル','small',NULL,NULL,'トイプードル（4kg）に使った。デザインや機能性には満足していたが、飛び出し防止のリードを犬が噛んだだけで、3回ほどの使用でちぎれてしまった。安全面が心配で、耐久性に不満を感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000633/1.1/sort3/'),
('luckynavi-pet-cart-yj006','フレンチブルドッグ',NULL,NULL,NULL,'フレンチブルドッグに使用。組み立てには少し手こずったが、慣れれば問題ないという。コットの組み立て方が分かりにくく、犬が縁に体重をかけるとへたることがあるため、コツを知りたいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000633/1.1/sort3/'),
('weimall-pet-cart-3way-pt0033','柴犬','small',NULL,'senior','11歳の柴犬（7.5kg）用。散歩中に歩くのを嫌がることがあり、年齢的に抱っこも難しくなってきたため購入した。組み立ては簡単で、価格にも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/301874_10016726/1.1/'),
('weimall-pet-cart-3way-pt0033',NULL,NULL,NULL,'scared','緑内障で目が見えなくなり、外を怖がるようになった犬のために購入。公園での散歩を喜んでいるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/301874_10016726/1.1/'),
('weimall-pet-cart-3way-pt0033','ヨークシャーテリア','small',NULL,NULL,'ヨーキー（2.9kg）が、飛び出し防止リードを付けていてもジャンプして宙づりになったという。すぐ抱き上げて無事だった。使い始めは蓋を閉めて慣らし、慣れてから開けるのがよいと勧めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/301874_10016726/1.1/'),
('weimall-pet-cart-3way-pt0033',NULL,'small',NULL,'multi','小型犬2匹で使っている。2匹だとやや狭い。キャリーと台車が分けられて車での移動に便利で、価格のわりにしっかりしている。ただ5回ほど使ったところで、タイヤを留める爪が壊れてタイヤが外れた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/301874_10016726/1.1/'),
('weimall-pet-cart-3way-pt0033',NULL,'small',NULL,NULL,'犬連れの旅行用に購入。4.5kgの犬が窮屈なく収まった。芝生などのでこぼこ道ではタイヤが外れたことがあり、星を1つ減らした。舗装路では問題なく、おおむね満足という。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/301874_10016726/1.1/'),
('luckynavi-pet-cart-3wheel-50kg','コーギー','medium',NULL,NULL,'コーギー（17kg）でも余裕で乗れた。前に使っていたカートを犬に壊されて買い替えたといい、価格以上にしっかりした作りだと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/'),
('luckynavi-pet-cart-3wheel-50kg',NULL,'small',NULL,'multi','7kgと4kgの2頭（シュナウザーとマルチーズ）で使用。2頭とも余裕があり、フレームは頑丈だった。一方、底のシートがファスナー付近から早く破れ、縫製には不満が残った。畳んだときが大きいので、車に積む前に寸法を確かめたほうがよいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/'),
('luckynavi-pet-cart-3wheel-50kg','シーズー','small',NULL,'multi','シーズー3匹で使用。ほかのバギーより広く、3匹で乗るには余裕があった。折りたたみや使い勝手は他社製と同程度。3輪のため、押すときにバランスを崩しかけることがあり、リードは4本あるとよかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/'),
('luckynavi-pet-cart-3wheel-50kg','雑種','medium',NULL,NULL,'元野犬の雑種（胴長約60cm・13kg）に使用。安定感があって走行も静かで、段差にも強いと感じている。中型犬だと、カート内のリード金具に不安が残る。付属のマットは薄いので別に敷くのがよく、畳むと大きい点も挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/'),
('luckynavi-pet-cart-3wheel-50kg','柴犬',NULL,NULL,NULL,'柴犬を乗せるつもりで購入したが、前輪の軸とハブにガタつきがあって大きく振動し、乗せて移動できないと感じた。不良品としての返品申請で写真に加えて走行中の動画まで求められたことに不満を示し、別のブランドを買い直したという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/sort3/'),
('luckynavi-pet-cart-3wheel-50kg',NULL,NULL,NULL,'puppy','後ろのロックがゆるく、犬が自分で開けて飛び出そうとしたため、紐で結んで対処した。大型犬を想定した商品でも、子犬が開けられないロックだとさらによい、という感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/sort3/')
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
('waonyaon-pet-cart-4wheel','柴犬（14kg）に使った。組み立てが簡単で、コットの高さがあるので安心感があるという。芝生でも押しやすい一方、コットの中に入り込んだ砂は掃除しにくいと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/','rakuten','372877_10000244:20260525:482b8f69:o20260518:s4'),
('waonyaon-pet-cart-4wheel','シェルティ（10kg）用。軽くて組み立てやすいが、前輪の固定のしかたが説明書だけでは分かりにくかった。シートベルトでの固定がやや弱く、犬が爪で開けようとするため、耐久性に不安を感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/','rakuten','372877_10000244:20260721:482b8f69:o20260710:s4'),
('waonyaon-pet-cart-4wheel','14歳の柴犬（9.3kg）との30分ほどの散歩に使っている。夏場は押すときに力がいるため、タオルを巻いて使っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/','rakuten','372877_10000244:20260809:482b8f69:o20260803:s4'),
('waonyaon-pet-cart-4wheel','18歳・8.6kgの雑種に、夏の散歩対策として購入した。移動中はコットのカバーを閉じて使う。折りたたむとコットの縁が開いてしまうため、固定できると便利、という提案もある。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/','rakuten','372877_10000244:20260512:5d9c5393:o20260509:s4'),
('waonyaon-pet-cart-4wheel','ボーダーコリー（12kg）で使用。胴の長い子に合う長さで、軽くコンパクトな点を評価している。ただ旅行中に犬が立ち上がって前に体重がかかると、カゴのマジックテープが外れてカゴがつぶれたといい、体重の軽い犬向きだとしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/sort3/','rakuten','372877_10000244:20250812:b7856f6c:o20250811:s4'),
('waonyaon-pet-cart-4wheel','夏のお出かけ用に、シェルティ（7kg）のために買った。価格と大きさには納得したが、組み立て説明書が分かりにくく、下の荷物入れのスナップの付け方がはっきりしなかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000244/1.1/sort3/','rakuten','372877_10000244:20250813:c00c68f5:o20250810:s3'),
('luckynavi-pet-cart-yj006','臆病で神経質なチワワ（2.5kg）の散歩用に買った。大きさは合っているが、前輪の片方のタイヤがはめにくく、改善してほしいと感じている。まだ使い始めたばかりという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000633/1.1/','rakuten','385578_10000633:20261102:21f2c17f:o20261028:s4'),
('luckynavi-pet-cart-yj006','ダックス1匹で使用。色と軽さに満足している。長さにはあまり余裕がなく少しぎりぎりだが、1匹なら問題ないという。カゴを付けたまま畳めるとよい、という要望もある。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000633/1.1/','rakuten','385578_10000633:20260427:c89c7cb0:o20260414:s4'),
('luckynavi-pet-cart-yj006','17歳の老犬の散歩用に購入。家の中で試した限りでは問題なく、組み立てもとても簡単だった。屋外での走行はこれからで、疲れたときに乗せられることで、飼い主の負担も減りそうだと期待している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000633/1.1/','rakuten','385578_10000633:20250908:24cdb717:o20250905:s5'),
('luckynavi-pet-cart-yj006','トイプードル（4kg）に使った。デザインや機能性には満足していたが、飛び出し防止のリードを犬が噛んだだけで、3回ほどの使用でちぎれてしまった。安全面が心配で、耐久性に不満を感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000633/1.1/sort3/','rakuten','385578_10000633:20240812:482b8f69:o20240331:s2'),
('luckynavi-pet-cart-yj006','フレンチブルドッグに使用。組み立てには少し手こずったが、慣れれば問題ないという。コットの組み立て方が分かりにくく、犬が縁に体重をかけるとへたることがあるため、コツを知りたいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000633/1.1/sort3/','rakuten','385578_10000633:20240915:482b8f69:o20240526:s3'),
('weimall-pet-cart-3way-pt0033','11歳の柴犬（7.5kg）用。散歩中に歩くのを嫌がることがあり、年齢的に抱っこも難しくなってきたため購入した。組み立ては簡単で、価格にも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/301874_10016726/1.1/','rakuten','301874_10016726:20260613:d62f3b00:o20260609:s4'),
('weimall-pet-cart-3way-pt0033','緑内障で目が見えなくなり、外を怖がるようになった犬のために購入。公園での散歩を喜んでいるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/301874_10016726/1.1/','rakuten','301874_10016726:20260507:482b8f69:o20260425:s5'),
('weimall-pet-cart-3way-pt0033','ヨーキー（2.9kg）が、飛び出し防止リードを付けていてもジャンプして宙づりになったという。すぐ抱き上げて無事だった。使い始めは蓋を閉めて慣らし、慣れてから開けるのがよいと勧めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/301874_10016726/1.1/','rakuten','301874_10016726:20260911:592b9a39:o20260728:s4'),
('weimall-pet-cart-3way-pt0033','小型犬2匹で使っている。2匹だとやや狭い。キャリーと台車が分けられて車での移動に便利で、価格のわりにしっかりしている。ただ5回ほど使ったところで、タイヤを留める爪が壊れてタイヤが外れた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/301874_10016726/1.1/','rakuten','301874_10016726:20260706:d01d2c5a:o20260619:s4'),
('weimall-pet-cart-3way-pt0033','犬連れの旅行用に購入。4.5kgの犬が窮屈なく収まった。芝生などのでこぼこ道ではタイヤが外れたことがあり、星を1つ減らした。舗装路では問題なく、おおむね満足という。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/301874_10016726/1.1/','rakuten','301874_10016726:20260820:482b8f69:o20260720:s4'),
('luckynavi-pet-cart-3wheel-50kg','コーギー（17kg）でも余裕で乗れた。前に使っていたカートを犬に壊されて買い替えたといい、価格以上にしっかりした作りだと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/','rakuten','385578_10000607:20260610:27bc6d88:o20260608:s5'),
('luckynavi-pet-cart-3wheel-50kg','7kgと4kgの2頭（シュナウザーとマルチーズ）で使用。2頭とも余裕があり、フレームは頑丈だった。一方、底のシートがファスナー付近から早く破れ、縫製には不満が残った。畳んだときが大きいので、車に積む前に寸法を確かめたほうがよいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/','rakuten','385578_10000607:20260318:bfaa39c2:o20260304:s4'),
('luckynavi-pet-cart-3wheel-50kg','シーズー3匹で使用。ほかのバギーより広く、3匹で乗るには余裕があった。折りたたみや使い勝手は他社製と同程度。3輪のため、押すときにバランスを崩しかけることがあり、リードは4本あるとよかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/','rakuten','385578_10000607:20260111:75af23ba:o20251026:s4'),
('luckynavi-pet-cart-3wheel-50kg','元野犬の雑種（胴長約60cm・13kg）に使用。安定感があって走行も静かで、段差にも強いと感じている。中型犬だと、カート内のリード金具に不安が残る。付属のマットは薄いので別に敷くのがよく、畳むと大きい点も挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/','rakuten','385578_10000607:20250724:66809e37:o20250705:s5'),
('luckynavi-pet-cart-3wheel-50kg','柴犬を乗せるつもりで購入したが、前輪の軸とハブにガタつきがあって大きく振動し、乗せて移動できないと感じた。不良品としての返品申請で写真に加えて走行中の動画まで求められたことに不満を示し、別のブランドを買い直したという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/sort3/','rakuten','385578_10000607:20260630:482b8f69:o20260624:s1'),
('luckynavi-pet-cart-3wheel-50kg','後ろのロックがゆるく、犬が自分で開けて飛び出そうとしたため、紐で結んで対処した。大型犬を想定した商品でも、子犬が開けられないロックだとさらによい、という感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385578_10000607/1.1/sort3/','rakuten','385578_10000607:20230506:482b8f69:o20230501:s3')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
