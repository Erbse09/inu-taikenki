-- 毎日小記事（2026-12-09）：犬のマナーベルト・マナーパンツ（/dog-manner-wear-guide）
-- 変更理由：小記事「犬のマナーベルト・マナーパンツの選び方」の商品4件と、楽天市場の公開購入者レビュー22件の要約を追加する（追加のみ）。新カテゴリ dog-manner-wear。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目（COOD マナーベルト 全27件〔取得できたのは2026-09-18時点の保存内容〕、アニビアワークス 全320件中30件、COOD マナーパンツ 全56件中30件、サスペンダー付き 全95件中30件）。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）22行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列のsha256先頭8桁。「購入者さん」は 482b8f69）。
-- 犬の判定：本文に犬・愛犬などの語か犬種名がある投稿だけ（猫の投稿、犬の記載がない投稿は除外）。
-- 想定追加件数：products 4 / reviews 22 / review_sources 22。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：登録候補すべてを別の質問文で照合し、一致したものだけ登録（同じ取得ツール・同じページ内容のため独立した手段ではない）。
-- 注意：出典ページの投稿には「さらに表示」の表示があり、本文が最後まで取れているかは取得ツールの回答（文が完結している）に依存する。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('cood-washable-manner-belt-male', 'COOD 洗えるマナーベルト（オス向け・パッドとのセット）', 'dog-manner-wear', 'https://www.amazon.co.jp/s?k=COOD+%E3%83%9E%E3%83%8A%E3%83%BC%E3%83%99%E3%83%AB%E3%83%88+%E7%8A%AC+%E6%B4%97%E3%81%88%E3%82%8B&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('aniviaworks-manner-belt', 'アニビアワークス マナーベルト（面ファスナー式・M／L／XLなど）', 'dog-manner-wear', 'https://www.amazon.co.jp/s?k=%E3%82%A2%E3%83%8B%E3%83%93%E3%82%A2%E3%83%AF%E3%83%BC%E3%82%AF%E3%82%B9+%E3%83%9E%E3%83%8A%E3%83%BC%E3%83%99%E3%83%AB%E3%83%88+%E7%8A%AC&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('cood-washable-manner-pants-female', 'COOD 洗えるマナーパンツ（女の子向け・おむつカバー）', 'dog-manner-wear', 'https://www.amazon.co.jp/s?k=COOD+%E3%83%9E%E3%83%8A%E3%83%BC%E3%83%91%E3%83%B3%E3%83%84+%E7%8A%AC+%E5%A5%B3%E3%81%AE%E5%AD%90+%E6%B4%97%E3%81%88%E3%82%8B&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('jsusa-suspender-manner-pants', 'サスペンダー付き犬用マナーパンツ（楽天 JS U.S.A 出品）', 'dog-manner-wear', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E3%83%9E%E3%83%8A%E3%83%BC%E3%83%91%E3%83%B3%E3%83%84+%E3%82%B5%E3%82%B9%E3%83%9A%E3%83%B3%E3%83%80%E3%83%BC%E4%BB%98%E3%81%8D&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('cood-washable-manner-belt-male','コーイケルホンディエ','medium',NULL,'senior size','13歳・14kgのコーイケルホンディエにLサイズがちょうどよかった。通気性はあまり期待できないと感じていて、暑いときはパッドを替えて使っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/'),
('cood-washable-manner-belt-male','ジャックラッセルテリア','medium',NULL,NULL,'8kgのジャックラッセル（男の子）にLサイズ。フェリー移動の備えに選んだ。漏れはなかったが、1回でパッドの水分がベルトまで染みたので、4時間もたせるのは難しいと判断している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/'),
('cood-washable-manner-belt-male','ジャックラッセルテリア','small',NULL,'senior','尿もれが出てきた6.8kgの老犬にMサイズ。紙おむつは蒸れてかゆがったが、こちらはずれて外れることがなく、見た目も気に入っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/'),
('cood-washable-manner-belt-male','トイプードル',NULL,NULL,'senior size','胴回り50cmのトイプードルが年齢で漏らすようになりLサイズを購入。少し余裕を残して合い、今のところ漏れはない。生地が厚いので夏は暑いかもしれない、とも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/'),
('cood-washable-manner-belt-male',NULL,NULL,NULL,NULL,'以前の紙のベルトは外れやすく、いかにもおむつという素材感も気になっていた。布に替えるとパッドがずれず、愛犬も嫌がらないので助かっている、という声。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/'),
('cood-washable-manner-belt-male',NULL,'medium',NULL,NULL,'10kg弱の保護犬にMサイズ。6時間もつという説明に期待したが、1回分も吸いきれず漏れた。洗濯では色落ちし、タグが取れて縮んだという不満も書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/'),
('aniviaworks-manner-belt','シェパード','large',NULL,NULL,'30kgのシェパードにXL。中に人用のパッドを足しても吸いきれず、毎日洗うことになるので洗い替えを買い足した。面ファスナーに毛や糸くずが付きやすいのも気になる点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/'),
('aniviaworks-manner-belt','ボストンテリア','medium',NULL,'size','3歳・7kg・胴回り37cmのボストンテリアにMサイズ。紙製は噛んで破られたが、これは無事。最初は落ち着かなかったものの、慣れてきた。少しずれても漏れてはいないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/'),
('aniviaworks-manner-belt','ボーダーコリー','medium',NULL,'puppy size','生後7か月・15kgのボーダーコリーにXLを選ぶと、大きすぎてだぶついた。硬めの面ファスナーは犬が外そうとしても外れず、その点はよい。Lへの買い替えを考えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/'),
('aniviaworks-manner-belt','ミニチュアピンシャー','small',NULL,'size','4kgのミニピンはMサイズがちょうどよかった。先に買ったLは大きすぎたとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/'),
('aniviaworks-manner-belt','ポメラニアンとスピッツのミックス',NULL,'fluffy',NULL,'毛がふさふさのポメスピにLサイズ。テープが大きくて着けやすく、毛も絡まなかった。中に別のマナーウェアを入れて使っているため、吸水力は分からないと断っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/'),
('aniviaworks-manner-belt','トイプードル',NULL,NULL,NULL,'トイプードルの夜のおしっこ対策に、おむつ代わりのMサイズを用意した。嫌がらず着けてくれたという。売り切れがちなので在庫はこまめに見るとよい、との助言も。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/'),
('cood-washable-manner-pants-female','ミニチュアダックスフンド','small',NULL,'size','5kgのMダックスにSサイズ。紙は噛みちぎるので布にしてよかった一方、少し大きいせいで、うんちが中に入り込むことがあり、対策を考えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000045/1.1/'),
('cood-washable-manner-pants-female','プードル','small',NULL,NULL,'5kgのプードルの女の子にSサイズ。夜の備えに使っていて、着けても気にならない様子なので追加で注文するつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000045/1.1/'),
('cood-washable-manner-pants-female','トイプードル',NULL,NULL,'senior size','熟睡すると漏れるようになった13歳のトイプードルにSサイズ。胴まわりは合ったが脚まわりがゆるく、そこから漏れないかが気がかり。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000045/1.1/'),
('cood-washable-manner-pants-female','トイプードル','small',NULL,'senior','17歳・3.3kgのトイプードル。粗相が増えて使い始めたところ、夜通し漏れず、洗う作業も苦にならないとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000045/1.1/'),
('cood-washable-manner-pants-female','ペキニーズ','small',NULL,'senior size','17歳・2.8kgのペキニーズにXSがぴったりで、横漏れもなかった。ただパッドが防水ではなく、そのたびに本体まで染みるのが惜しい。パンツ自体はまた買うそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000045/1.1/'),
('jsusa-suspender-manner-pants','ミニチュアシュナウザー','medium',NULL,'senior','15歳・7.5kgのMシュナウザー（オス）。パンツやベルトは外れてしまったが、吊りひも付きは体に合った。着せるときは嫌がるものの、外れない点を評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10001567/1.1/'),
('jsusa-suspender-manner-pants','柴犬','small',NULL,'senior size','ハイシニアで6.6kgの柴犬用に買ったが、サイズ選びを失敗。長さを基準に選ぶほうがよかったと感じ、手頃なのでLも買い足した。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10001567/1.1/'),
('jsusa-suspender-manner-pants','チワワ','small',NULL,'size','尻尾の穴が大きいものを探し、3kgのチワワにSサイズ。うんちは外に出せたが、服がやや大きくて尿が少し漏れたため、パッドの位置を調整しているところ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10001567/1.1/'),
('jsusa-suspender-manner-pants',NULL,'medium',NULL,'senior size','8kg・15歳の中型犬には寸法が小さく、合わなかった。生地の柔らかさと通気性はよいと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10001567/1.1/'),
('jsusa-suspender-manner-pants','豆柴','small',NULL,NULL,'4.8kgの豆柴で大きさは合ったが、首のゴムが弱くて頭を抜かれてしまった。ゴムの背中側にリボンを結んで首輪のようにしてからは、脱げていないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10001567/1.1/')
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
('cood-washable-manner-belt-male','13歳・14kgのコーイケルホンディエにLサイズがちょうどよかった。通気性はあまり期待できないと感じていて、暑いときはパッドを替えて使っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/','rakuten','401620_10000032:20250620:482b8f69:o20250616:s5'),
('cood-washable-manner-belt-male','8kgのジャックラッセル（男の子）にLサイズ。フェリー移動の備えに選んだ。漏れはなかったが、1回でパッドの水分がベルトまで染みたので、4時間もたせるのは難しいと判断している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/','rakuten','401620_10000032:20230430:c11bd60b:o20230427:s4'),
('cood-washable-manner-belt-male','尿もれが出てきた6.8kgの老犬にMサイズ。紙おむつは蒸れてかゆがったが、こちらはずれて外れることがなく、見た目も気に入っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/','rakuten','401620_10000032:20220911:482b8f69:o20220908:s5'),
('cood-washable-manner-belt-male','胴回り50cmのトイプードルが年齢で漏らすようになりLサイズを購入。少し余裕を残して合い、今のところ漏れはない。生地が厚いので夏は暑いかもしれない、とも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/','rakuten','401620_10000032:20230419:af660eca:o20230415:s5'),
('cood-washable-manner-belt-male','以前の紙のベルトは外れやすく、いかにもおむつという素材感も気になっていた。布に替えるとパッドがずれず、愛犬も嫌がらないので助かっている、という声。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/','rakuten','401620_10000032:20230105:e632fb77:o20230103:s5'),
('cood-washable-manner-belt-male','10kg弱の保護犬にMサイズ。6時間もつという説明に期待したが、1回分も吸いきれず漏れた。洗濯では色落ちし、タグが取れて縮んだという不満も書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000032/1.1/','rakuten','401620_10000032:20240225:712ae8f9:o20240222:s2'),
('aniviaworks-manner-belt','30kgのシェパードにXL。中に人用のパッドを足しても吸いきれず、毎日洗うことになるので洗い替えを買い足した。面ファスナーに毛や糸くずが付きやすいのも気になる点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/','rakuten','412632_10000090:20260514:482b8f69:o20260426:s4'),
('aniviaworks-manner-belt','3歳・7kg・胴回り37cmのボストンテリアにMサイズ。紙製は噛んで破られたが、これは無事。最初は落ち着かなかったものの、慣れてきた。少しずれても漏れてはいないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/','rakuten','412632_10000090:20260228:482b8f69:o20260220:s5'),
('aniviaworks-manner-belt','生後7か月・15kgのボーダーコリーにXLを選ぶと、大きすぎてだぶついた。硬めの面ファスナーは犬が外そうとしても外れず、その点はよい。Lへの買い替えを考えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/','rakuten','412632_10000090:20260605:17082d3d:o20260603:s4'),
('aniviaworks-manner-belt','4kgのミニピンはMサイズがちょうどよかった。先に買ったLは大きすぎたとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/','rakuten','412632_10000090:20260604:0c33ccc8:o20260518:s5'),
('aniviaworks-manner-belt','毛がふさふさのポメスピにLサイズ。テープが大きくて着けやすく、毛も絡まなかった。中に別のマナーウェアを入れて使っているため、吸水力は分からないと断っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/','rakuten','412632_10000090:20260927:0a141aed:o20260830:s5'),
('aniviaworks-manner-belt','トイプードルの夜のおしっこ対策に、おむつ代わりのMサイズを用意した。嫌がらず着けてくれたという。売り切れがちなので在庫はこまめに見るとよい、との助言も。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000090/1.1/','rakuten','412632_10000090:20260326:0f6ec635:o20260325:s5'),
('cood-washable-manner-pants-female','5kgのMダックスにSサイズ。紙は噛みちぎるので布にしてよかった一方、少し大きいせいで、うんちが中に入り込むことがあり、対策を考えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000045/1.1/','rakuten','401620_10000045:20260206:482b8f69:o20260202:s4'),
('cood-washable-manner-pants-female','5kgのプードルの女の子にSサイズ。夜の備えに使っていて、着けても気にならない様子なので追加で注文するつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000045/1.1/','rakuten','401620_10000045:20230602:1d51695d:o20230530:s5'),
('cood-washable-manner-pants-female','熟睡すると漏れるようになった13歳のトイプードルにSサイズ。胴まわりは合ったが脚まわりがゆるく、そこから漏れないかが気がかり。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000045/1.1/','rakuten','401620_10000045:20230731:e3490153:o20230725:s4'),
('cood-washable-manner-pants-female','17歳・3.3kgのトイプードル。粗相が増えて使い始めたところ、夜通し漏れず、洗う作業も苦にならないとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000045/1.1/','rakuten','401620_10000045:20230110:4a3dbaae:o20230104:s5'),
('cood-washable-manner-pants-female','17歳・2.8kgのペキニーズにXSがぴったりで、横漏れもなかった。ただパッドが防水ではなく、そのたびに本体まで染みるのが惜しい。パンツ自体はまた買うそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/401620_10000045/1.1/','rakuten','401620_10000045:20240315:c9136fa9:o20240310:s4'),
('jsusa-suspender-manner-pants','15歳・7.5kgのMシュナウザー（オス）。パンツやベルトは外れてしまったが、吊りひも付きは体に合った。着せるときは嫌がるものの、外れない点を評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10001567/1.1/','rakuten','372133_10001567:20260107:55d740ef:o20251223:s5'),
('jsusa-suspender-manner-pants','ハイシニアで6.6kgの柴犬用に買ったが、サイズ選びを失敗。長さを基準に選ぶほうがよかったと感じ、手頃なのでLも買い足した。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10001567/1.1/','rakuten','372133_10001567:20260605:482b8f69:o20260602:s5'),
('jsusa-suspender-manner-pants','尻尾の穴が大きいものを探し、3kgのチワワにSサイズ。うんちは外に出せたが、服がやや大きくて尿が少し漏れたため、パッドの位置を調整しているところ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10001567/1.1/','rakuten','372133_10001567:20250609:d770ae4d:o20250605:s4'),
('jsusa-suspender-manner-pants','8kg・15歳の中型犬には寸法が小さく、合わなかった。生地の柔らかさと通気性はよいと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10001567/1.1/','rakuten','372133_10001567:20250118:0976ef8d:o20250107:s4'),
('jsusa-suspender-manner-pants','4.8kgの豆柴で大きさは合ったが、首のゴムが弱くて頭を抜かれてしまった。ゴムの背中側にリボンを結んで首輪のようにしてからは、脱げていないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10001567/1.1/','rakuten','372133_10001567:20240701:5294f00a:o20240624:s4')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
