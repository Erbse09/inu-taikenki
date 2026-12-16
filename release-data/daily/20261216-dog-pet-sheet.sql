-- 3日ごと本記事（2026-12-16）：犬用ペットシーツ（/dog-pet-sheet）
-- 変更理由：本記事「犬用ペットシーツを公開口コミで比較」の商品8件と、楽天市場の公開購入者レビュー69件の要約を追加する（追加のみ）。新カテゴリ dog-pet-sheet。
-- 出典：各商品の楽天市場レビュー一覧ページの1ページ目（標準の並び順・30件表示。この取得手段では2ページ目以降を開けなかった）。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）69行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは「さん」を含む表示名のsha256先頭8桁）。
-- 犬の判定：本文に犬・愛犬・わんこ・子犬・老犬・犬種名・小型犬／中型犬／大型犬がある投稿だけ。猫・モルモットに使った投稿、動物が書かれていない投稿は使わない。
-- 想定追加件数：products 8 / reviews 69 / review_sources 69。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：候補83行すべてを出典ページで別の聞き方により読み直して照合（同じ取得ツールのため独立した確認ではない）。収録69行。除外14行＝星の数の食い違い2、表示名の表記（全角・半角）が読み直しで一致しない1、使用前・未使用の投稿5、現在は猫に使用1、内容が価格・配送だけ2、同じ投稿者の似た内容3。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が、2回の読み取りで一致した内容だけから作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('petkan-thin-pet-sheet-bulk', 'Pet館 ペットシーツ 薄型 業務用ケース（レギュラー800枚・ワイド400枚ほか）', 'dog-pet-sheet', 'https://www.amazon.co.jp/s?k=%E3%83%9A%E3%83%83%E3%83%88%E3%82%B7%E3%83%BC%E3%83%84+%E8%96%84%E5%9E%8B+%E3%83%AC%E3%82%AE%E3%83%A5%E3%83%A9%E3%83%BC+800%E6%9E%9A+%E6%A5%AD%E5%8B%99%E7%94%A8&tag=100things-22', 1),
('petthree-thin-pet-sheet-bulk', 'PET THREE ペットシーツ 薄型 業務用ケース（レギュラー800枚・ワイド400枚・スーパーワイド200枚）', 'dog-pet-sheet', 'https://www.amazon.co.jp/s?k=%E3%83%9A%E3%83%83%E3%83%88%E3%82%B7%E3%83%BC%E3%83%84+%E8%96%84%E5%9E%8B+%E3%83%AF%E3%82%A4%E3%83%89+400%E6%9E%9A+%E6%A5%AD%E5%8B%99%E7%94%A8&tag=100things-22', 1),
('petsvillage-thick-charcoal-pet-sheet', 'ペッツビレッジクロス 厚型 炭入り消臭ペットシーツ（レギュラー・ワイド・スーパーワイド）', 'dog-pet-sheet', 'https://www.amazon.co.jp/s?k=%E3%83%9A%E3%83%83%E3%83%88%E3%82%B7%E3%83%BC%E3%83%84+%E5%8E%9A%E5%9E%8B+%E7%82%AD%E5%85%A5%E3%82%8A+%E6%B6%88%E8%87%AD+%E7%8A%AC&tag=100things-22', 1),
('kocho-neosheet-carbon-dx', 'コーチョー ネオシーツ カーボンDX 超厚型 炭シート（日本製）', 'dog-pet-sheet', 'https://www.amazon.co.jp/s?k=%E3%83%8D%E3%82%AA%E3%82%B7%E3%83%BC%E3%83%84+%E3%82%AB%E3%83%BC%E3%83%9C%E3%83%B3DX&tag=100things-22', 1),
('unicharm-deosheet-unscented', 'ユニ・チャーム デオシート しっかり超吸収 無香消臭タイプ（レギュラー）', 'dog-pet-sheet', 'https://www.amazon.co.jp/s?k=%E3%83%87%E3%82%AA%E3%82%B7%E3%83%BC%E3%83%88+%E3%81%97%E3%81%A3%E3%81%8B%E3%82%8A%E8%B6%85%E5%90%B8%E5%8F%8E+%E7%84%A1%E9%A6%99%E6%B6%88%E8%87%AD%E3%82%BF%E3%82%A4%E3%83%97+%E3%83%AC%E3%82%AE%E3%83%A5%E3%83%A9%E3%83%BC&tag=100things-22', 1),
('rakuten24-thick-soap-pet-sheet', '楽天24 オリジナル ペットシーツ 厚型 せっけんの香り', 'dog-pet-sheet', 'https://www.amazon.co.jp/s?k=%E3%83%9A%E3%83%83%E3%83%88%E3%82%B7%E3%83%BC%E3%83%84+%E5%8E%9A%E5%9E%8B+%E3%81%9B%E3%81%A3%E3%81%91%E3%82%93%E3%81%AE%E9%A6%99%E3%82%8A&tag=100things-22', 1),
('next-washable-pet-sheet', 'Nextオンライン 洗えるペットシーツ（滑り止め付き・S／M／L／XL）', 'dog-pet-sheet', 'https://www.amazon.co.jp/s?k=%E6%B4%97%E3%81%88%E3%82%8B%E3%83%9A%E3%83%83%E3%83%88%E3%82%B7%E3%83%BC%E3%83%84+%E6%BB%91%E3%82%8A%E6%AD%A2%E3%82%81+%E7%8A%AC+%E9%98%B2%E6%B0%B4&tag=100things-22', 1),
('ponpolys-washable-pet-sheet-premier2', 'ポンポリース 洗えるペットシーツ 制菌ペットシーツプレミア2（日本製・M 50×70cm 3枚）', 'dog-pet-sheet', 'https://www.amazon.co.jp/s?k=%E3%83%9D%E3%83%B3%E3%83%9D%E3%83%AA%E3%83%BC%E3%82%B9+%E6%B4%97%E3%81%88%E3%82%8B+%E3%83%9A%E3%83%83%E3%83%88%E3%82%B7%E3%83%BC%E3%83%84+%E3%83%97%E3%83%AC%E3%83%9F%E3%82%A22&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('petkan-thin-pet-sheet-bulk',NULL,NULL,NULL,'multi size','12kgの犬にはレギュラーだと少し小さく、ワイドに替えてから漏れの心配がなくなった。多頭飼いなので、この値段で買えるのは助かると話している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/'),
('petkan-thin-pet-sheet-bulk','ミニチュアダックスフンド',NULL,NULL,NULL,'水をよく飲んで尿の多いミニチュアダックス。格安のシートの中では吸収力が飛び抜けていて、漏らさず受け止めるので、もうほかのシートには戻れないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/'),
('petkan-thin-pet-sheet-bulk','トイプードル',NULL,NULL,NULL,'トイプードルに使用。薄手でも吸い込みはしっかりしている。孫のおむつ替えのときに下に敷くなど、犬のトイレ以外にも使い回している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/'),
('petkan-thin-pet-sheet-bulk',NULL,'small',NULL,'repeat','小型犬なので、この薄さでも足りていると感じている。発送が早いのも助かる点として挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/'),
('petkan-thin-pet-sheet-bulk',NULL,'large',NULL,'repeat','先代の大型犬2頭のころから使い続け、今は超大型犬と暮らす。吸収が速く、爪が引っかかっても破れない。厚型のシートと組み合わせて使っているとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/'),
('petkan-thin-pet-sheet-bulk','シーズー・5kg前後',NULL,NULL,NULL,'5kg前後のシー・ズーで、用を足すたびに交換するので安さがありがたい。薄型のぶん尿は少し広がるが、裏まで染みたことはないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/'),
('petkan-thin-pet-sheet-bulk',NULL,'small',NULL,'multi','小型犬3匹で1日に20枚ほど使うため、安さに助けられている。注文後すぐ届き、これまで破損もなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/'),
('petkan-thin-pet-sheet-bulk',NULL,NULL,NULL,'multi senior','13歳の2匹で使用。朝の多めの尿も吸ってくれるが、年をとって踏むようになり足が汚れることがあるため、夜は厚手のシートに切り替えているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/'),
('petkan-thin-pet-sheet-bulk',NULL,'medium',NULL,NULL,'13kgの中型犬が一度にたくさんしても、このシートでは漏れたことがない。前の製品では漏れがあったという。表面が青く、裏表を見分けやすい点も挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/'),
('petkan-thin-pet-sheet-bulk','ゴールデンレトリバー',NULL,NULL,NULL,'ゴールデンレトリバー。暑さで尿の量が増え、前の安いシートでは漏れて困っていたが、これに替えて漏れなくなり後始末が楽になったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/'),
('petkan-thin-pet-sheet-bulk',NULL,NULL,NULL,NULL,'潔癖な性格の犬で、すぐ取り替えてほしがる。厚手のものより吸収は弱いと認めつつ、値段を気にせず何度も替えられる点を評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/'),
('petthree-thin-pet-sheet-bulk',NULL,NULL,NULL,'puppy repeat','迎えた子犬のトイレトレーニングでシートを大量に使うため、前に役立った同じ商品を再購入した。枚数の割に安いのが助かるとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/'),
('petthree-thin-pet-sheet-bulk','トイプードル×ヨークシャーテリア、マルチーズ',NULL,NULL,'multi','トイプー×ヨーキーのMIXとマルチーズの2頭。薄めで最初は不安だったが、濡れたらすぐ替えるので困っていない。マルチーズは少し濡れただけでも嫌がるので、この枚数と値段はありがたいという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/'),
('petthree-thin-pet-sheet-bulk',NULL,'small',NULL,'multi repeat','小型犬2匹の家。汚れているとトイレに入らないので、濡れたらすぐ交換する使い方なら薄さは問題ない。消費が多く、半額クーポンが助かったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/'),
('petthree-thin-pet-sheet-bulk',NULL,'large',NULL,NULL,'大型犬だと、朝いちばんの多い尿は受け止めきれずに漏れてしまう。日中の1回分なら十分もつとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/'),
('petthree-thin-pet-sheet-bulk',NULL,NULL,NULL,'multi','複数の犬にスーパーワイドを使っている。薄いのに吸収がよく、においも気にならない。こまめに替えてトイレを清潔に保てると感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/'),
('petthree-thin-pet-sheet-bulk',NULL,NULL,NULL,'senior','体調のすぐれない老犬のため、部屋じゅうに敷いている。おしっこのたびに替えるので、においは気にならないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/'),
('petthree-thin-pet-sheet-bulk',NULL,NULL,NULL,'repeat','少しでも汚れていると別の場所でしてしまう犬なので、数か所に敷いてこまめに替えている。尿で色が変わって分かりやすく、ほかの商品を試したあとに戻ってきたという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/'),
('petthree-thin-pet-sheet-bulk','チワワ',NULL,NULL,'size','チワワは1回の量が少ないので、薄めでも十分。もっと大きな犬なら厚手を選ぶかもしれない、と書き添えている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/'),
('petsvillage-thick-charcoal-pet-sheet','ミニチュアダックスフンド・1歳',NULL,NULL,NULL,'1歳過ぎのミニチュアダックス。ケージにワイドを3枚敷き、1枚を5回ほど使ってから捨てる。家族が留守がちなので、消臭と吸収の強いこのシートが欠かせないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/200195_10006727/1.1/'),
('petsvillage-thick-charcoal-pet-sheet',NULL,NULL,NULL,'puppy','子犬のトイレトレーニング中、粗相の吸い取りに使用。前の店のシートより尿のにおいが気にならなくなった。一方、時間がたつとどこで失敗したか分かりにくいという欠点を挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/200195_10006727/1.1/'),
('petsvillage-thick-charcoal-pet-sheet','フレンチブルドッグ・10kg',NULL,NULL,NULL,'10kgのフレンチブルドッグ。以前の緑茶入りシーツは歩くと滑っていた。替えてからは外出から戻っても、においが抑えられている気がするそうだ。この体重なら3回分くらいは吸えそうだと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/200195_10006727/1.1/'),
('petsvillage-thick-charcoal-pet-sheet',NULL,NULL,NULL,NULL,'室内で飼う大型犬に近い体格の犬用。一般的なシートより消臭が効く印象だが、シートを掘ったりかじったりする犬だと後片付けが大変になると注意している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/200195_10006727/1.1/'),
('petsvillage-thick-charcoal-pet-sheet',NULL,NULL,NULL,'puppy','子犬が薄型だと足裏を汚していた。厚型にしたら1日25〜30枚が3〜5枚に減り、費用はほぼ同じで足の汚れも改善。消臭の差ははっきり分からず、次は超厚型を試すつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/200195_10006727/1.1/'),
('kocho-neosheet-carbon-dx',NULL,'large',NULL,NULL,'薬の影響で水をよく飲み尿の多い大型犬にも、しっかり吸収していると感じている。厚手で、表面が灰色なので部屋で目立ちにくい点も気に入っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/'),
('kocho-neosheet-carbon-dx',NULL,NULL,NULL,'multi','4頭飼いで消費は多いが、おしっこのにおいがしないのが気に入っている。ただ、うんちのにおいは残ると正直に書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/'),
('kocho-neosheet-carbon-dx','チワワ',NULL,NULL,NULL,'チワワが同じ場所に3回しても漏れなかった。厚みがあって消臭力も高いと評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/'),
('kocho-neosheet-carbon-dx','ポメラニアン・1.8kg',NULL,NULL,NULL,'1.8kgのポメラニアン。かなり厚手で、2〜3回しても臭いは少なく、踏んでも足裏が濡れなかった。値段がやや高いのが不満点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/'),
('kocho-neosheet-carbon-dx',NULL,'medium',NULL,'repeat','尿量の多い中型犬でも留守番の間をしのげるので、買い続けている。値上げは残念だがシートそのものには満足、という評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/'),
('kocho-neosheet-carbon-dx',NULL,'medium',NULL,NULL,'大きくて薄いスーパーワイドの上に重ねる使い方。中型犬の2回分でも問題なく、冬場もにおいが気にならないと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/'),
('kocho-neosheet-carbon-dx',NULL,NULL,NULL,'multi repeat','2頭飼いで、このメーカーの炭シートを以前から愛用。新しい商品は前とあまり変わらない印象だが、吸収はほかの製品より上。値段は高めでも使い続けるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/'),
('kocho-neosheet-carbon-dx',NULL,NULL,NULL,'multi','5kgと3kgの2匹が日中留守番する間の尿をしっかり吸い、足にも付かなかった。炭入りで夏でもにおいが少なく、割安だと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/'),
('kocho-neosheet-carbon-dx',NULL,NULL,NULL,'senior','高齢の愛犬に毎日使うので、まとめ買いできて助かった。吸収と消臭のどちらも高いと評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/'),
('kocho-neosheet-carbon-dx',NULL,NULL,NULL,NULL,'自分の尿をなめる癖がある保護犬。吸収が速いので、なめる音が聞こえなくなった。4袋入りの箱は大きく重いのが難点だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/'),
('kocho-neosheet-carbon-dx',NULL,NULL,NULL,'multi','2匹のうち1匹がこのシートを気に入らず、失敗するようになった。吸収はしっかりしているが、犬にも好みがあると感じたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.product_id,n.dog_breed,n.dog_size,n.coat_type,n.needs,n.summary,n.source_type,n.source_url
FROM new_reviews n
WHERE NOT EXISTS (
  SELECT 1 FROM reviews r
  WHERE r.product_id=n.product_id
    AND r.summary=n.summary
);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('unicharm-deosheet-unscented',NULL,NULL,NULL,NULL,'家族の犬用。小さめのシートをつないで使っていて、商品自体は気に入っている。ただ届いた袋の一つに小さな穴があり、衛生面が心配なので検品をしっかりしてほしいと求めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/'),
('unicharm-deosheet-unscented',NULL,NULL,NULL,'multi','2匹の愛犬で頻繁に替えるため、1袋がすぐなくなる。今回は安く買えたので8袋をまとめて購入したという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/'),
('unicharm-deosheet-unscented',NULL,NULL,NULL,'scent','いつもは香り付きを買っていたが、無香料を試したら愛犬が迷わずこのシートで用を足した。脚が濡れないところも気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/'),
('unicharm-deosheet-unscented','トイプードル・8歳',NULL,NULL,'repeat','8歳のトイプードルに長年使っている。吸収力に満足しているので、他社に替える気はないそうだ。ほかの製品と比べたことはないとも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/'),
('unicharm-deosheet-unscented',NULL,NULL,NULL,'puppy','子犬のころに他社品をいくつか試し、これに落ち着いた。以前より大きさ・厚み・枚数が少し減ったと感じるが、吸収がよく臭いが残らない点を評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/'),
('unicharm-deosheet-unscented',NULL,NULL,NULL,'multi puppy repeat','2匹が子犬のころから使っていて、1日にかなりの枚数を使うので家に買い置きしている。吸収力は良いが、値上がりが続くのが悩みだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/'),
('rakuten24-thick-soap-pet-sheet',NULL,NULL,NULL,'scent','せっけんの香りがあると、シーツを替えるときの気分が違うという。ただし、犬の尿や便のにおいそのものが消えるわけではないと書いている。品切れが多いので、在庫があるときにまとめて買ったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217176_10113781/1.1/'),
('rakuten24-thick-soap-pet-sheet',NULL,NULL,NULL,'multi scent','多頭飼い。量の割に値段が手頃。香りは好みが分かれそうだが本人は嫌いではない。用を足したあと後ろ足でかく犬がいても破れず、吸収も問題ないとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217176_10113781/1.1/'),
('rakuten24-thick-soap-pet-sheet','キャバリア2頭',NULL,NULL,'multi','キャバリア2匹に使用。厚型というより中くらいの厚さで、かさばらずちょうど良い。吸収は比較的速く足跡も付きにくいが、大型犬だと表面が破れるかもしれないと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217176_10113781/1.1/'),
('rakuten24-thick-soap-pet-sheet','ミニチュアダックスフンド2頭・5kg弱と7kg',NULL,NULL,'multi senior scent','5kg弱と7kgのミニチュアダックス2頭。年をとって尿量が増え、薄型から厚型に替えて漏れなくなった。尿の色を見たくて白いシートを選んだという。せっけんの香りは嫌な香りではないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217176_10113781/1.1/'),
('rakuten24-thick-soap-pet-sheet',NULL,NULL,NULL,'senior scent','無香料が売り切れていて、せっけんの香りを選んだ。香りはきつすぎず心地よい。前のシートより表面が滑りにくく、シニア犬に合っていたとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217176_10113781/1.1/'),
('next-washable-pet-sheet','トイプードル',NULL,NULL,'senior','老犬のトイプードル。使い捨てシートは蹴ってぐしゃぐしゃにされていたが、これは何度しても濡れた感じがなく、臭いも少ない。Lを3枚買ったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet',NULL,NULL,NULL,'senior','年をとった犬が1階でもトイレできるように、予備としてSサイズを購入。洗って繰り返し使えるのがエコだと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet','トイプードル2頭',NULL,NULL,'multi','トイプードル2匹でLを使用。乗ってもずれず、漏れもなく、洗ったあとの乾きも早い。うんち用には紙のトイレシートを1枚重ねているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet','スタンダードプードル・3か月',NULL,NULL,'puppy size','生後3か月ほどのスタンダードプードル。ベッドに上がるようになり、そこで粗相したのでXLを敷いた。ベッドの幅にぴったり合ったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet',NULL,'large',NULL,'puppy','大型犬の子犬。最初は引っ張ってくしゃくしゃにしたが、だんだんマットの上でするようになった。滑り止めが効き、かじってもほつれない。ただ尿量が多くて吸水が追いつかず、触ると湿っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet',NULL,NULL,NULL,'multi senior','3頭のうち2頭が足腰の弱った老犬。紙のシーツはずれたり破かれたりしていたが、これはずれも破れもない。洗剤と酸素系漂白剤で洗えば、においも残らないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet',NULL,NULL,NULL,'puppy size','子犬のケージ用。紙のシートをかじってしまう時期でも、これは吸水がよい。ケージに合うサイズを選べたのも良かったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet',NULL,NULL,NULL,'senior','薬の影響で夜のおしっこが増えたハイシニア犬に、紙のシートと併用している。雨の日に室内で干すなら、脱水を3回ほどかけるのがよいと助言している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet',NULL,'small',NULL,NULL,'1歳過ぎの小型犬がトレーの縁の段差を嫌がっていた。このマットをトレー代わりにして紙シートを重ねたら、ほぼ毎回そこでするようになったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet',NULL,NULL,NULL,'senior','ハイシニアの犬がシートの端でするようになり、下にこのマットを敷いた。多少ずれても床が濡れず、掃除が楽になった。マットに付いた血で、肉球と爪の付け根の傷に気づけたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet','柴犬・5か月',NULL,NULL,'multi puppy mischief','5か月の柴犬と6歳の先住犬。紙シートを食べてしまういたずらがなくなり、留守中もこの上でしてくれる。洗濯機で脱水しても水が抜けきらず、干すと垂れるのが難点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet',NULL,NULL,NULL,NULL,'トイレ以外に、風呂上がりの脱衣所で使っている。犬が滑らず床も濡れず、臭いも残らない点が気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('next-washable-pet-sheet','トイプードル・4歳',NULL,NULL,NULL,'もうすぐ4歳のトイプードルにM。吸水がよく下への漏れはまったくなかったが、四隅が浮いてくるのが気になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/'),
('ponpolys-washable-pet-sheet-premier2',NULL,NULL,NULL,'senior mischief','留守番中にポリマー入りのシーツを食べてしまう老犬の対策に。尿はすぐ吸い取り、色汚れも水洗いで落ちる。ただ、毎回床に固定する手間が面倒だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/'),
('ponpolys-washable-pet-sheet-premier2',NULL,NULL,NULL,'puppy','トイレの隅でしてしまう子犬の、床汚れ防止に使っている。手洗いだけだとにおいが残るので、洗濯機でも洗っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/'),
('ponpolys-washable-pet-sheet-premier2','豆柴',NULL,NULL,NULL,'一度の量が多い豆柴でも、よく吸う。裏面でも吸水し、かんでもぼろぼろにならないので、留守番中も安心して使えると書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/'),
('ponpolys-washable-pet-sheet-premier2','ポメラニアン',NULL,NULL,'repeat','かみ癖のあるポメラニアンでも破れず、吸収もよい。何度も洗ううちに尿臭は多少残るが、ほかの製品よりは少ないと感じているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/'),
('ponpolys-washable-pet-sheet-premier2',NULL,NULL,NULL,'senior','老犬の介護に使い、紙シーツの下にも敷いている。汚れがさっと落ちて、すぐ乾くので重宝しているとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/'),
('ponpolys-washable-pet-sheet-premier2','ヨークシャーテリア・16歳',NULL,NULL,'senior','16歳のヨーキーが後ろ足が弱ってトイレに間に合わず、周りを濡らすことが増えた。3枚を広げて敷き、今のところ滑る様子はない。吸収や傷み具合はこれから見るとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/'),
('ponpolys-washable-pet-sheet-premier2',NULL,NULL,NULL,'senior','粗相が増えたシニア犬のため、以前は床に両面テープで紙シートを貼っていたが見た目が悪かった。こちらは見栄えがよく、時間がたつと粗相の跡も分からなくなる。洗ってもすぐ乾くそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/'),
('ponpolys-washable-pet-sheet-premier2','マルプー',NULL,NULL,'repeat','いつもトイレを外してフローリングにしていたマルプーの女の子が、このシートの上でするようになった。また買うつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/'),
('ponpolys-washable-pet-sheet-premier2',NULL,'small',NULL,NULL,'小型犬1頭で使用。尿はすぐには吸い込まず、しばらくすると表面がさらっとする。繰り返し使っても吸収が落ちず、1日1回の交換で足り、ゴミが大きく減ったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/'),
('ponpolys-washable-pet-sheet-premier2','ミニチュアダックスフンド2頭・15歳と13歳',NULL,NULL,'multi senior','15歳と13歳のミニチュアダックス。前足はトレーに乗っても後ろ足がはみ出すため、トレーの下に敷いている。吸収がよく尿臭も気にならず、乾きも早いので3枚買い足したそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.product_id,n.dog_breed,n.dog_size,n.coat_type,n.needs,n.summary,n.source_type,n.source_url
FROM new_reviews n
WHERE NOT EXISTS (
  SELECT 1 FROM reviews r
  WHERE r.product_id=n.product_id
    AND r.summary=n.summary
);

WITH new_sources(product_id,summary,source_type,source_url,source_platform,source_review_id) AS (
VALUES
('petkan-thin-pet-sheet-bulk','12kgの犬にはレギュラーだと少し小さく、ワイドに替えてから漏れの心配がなくなった。多頭飼いなので、この値段で買えるのは助かると話している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/','rakuten','201535_10004557:20251219:436d1841:o20251204:s5'),
('petkan-thin-pet-sheet-bulk','水をよく飲んで尿の多いミニチュアダックス。格安のシートの中では吸収力が飛び抜けていて、漏らさず受け止めるので、もうほかのシートには戻れないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/','rakuten','201535_10004557:20260917:482b8f69:o20260906:s5'),
('petkan-thin-pet-sheet-bulk','トイプードルに使用。薄手でも吸い込みはしっかりしている。孫のおむつ替えのときに下に敷くなど、犬のトイレ以外にも使い回している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/','rakuten','201535_10004557:20260625:8e896316:o20260615:s4'),
('petkan-thin-pet-sheet-bulk','小型犬なので、この薄さでも足りていると感じている。発送が早いのも助かる点として挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/','rakuten','201535_10004557:20261028:1d0ce730:o20261020:s5'),
('petkan-thin-pet-sheet-bulk','先代の大型犬2頭のころから使い続け、今は超大型犬と暮らす。吸収が速く、爪が引っかかっても破れない。厚型のシートと組み合わせて使っているとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/','rakuten','201535_10004557:20260608:a2f19a6c:o20260604:s5'),
('petkan-thin-pet-sheet-bulk','5kg前後のシー・ズーで、用を足すたびに交換するので安さがありがたい。薄型のぶん尿は少し広がるが、裏まで染みたことはないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/','rakuten','201535_10004557:20260423:df86262c:o20260325:s5'),
('petkan-thin-pet-sheet-bulk','小型犬3匹で1日に20枚ほど使うため、安さに助けられている。注文後すぐ届き、これまで破損もなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/','rakuten','201535_10004557:20260115:1d0ce730:o20260109:s5'),
('petkan-thin-pet-sheet-bulk','13歳の2匹で使用。朝の多めの尿も吸ってくれるが、年をとって踏むようになり足が汚れることがあるため、夜は厚手のシートに切り替えているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/','rakuten','201535_10004557:20261122:482b8f69:o20261115:s5'),
('petkan-thin-pet-sheet-bulk','13kgの中型犬が一度にたくさんしても、このシートでは漏れたことがない。前の製品では漏れがあったという。表面が青く、裏表を見分けやすい点も挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/','rakuten','201535_10004557:20260801:482b8f69:o20260330:s5'),
('petkan-thin-pet-sheet-bulk','ゴールデンレトリバー。暑さで尿の量が増え、前の安いシートでは漏れて困っていたが、これに替えて漏れなくなり後始末が楽になったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/','rakuten','201535_10004557:20260727:30d9d765:o20260710:s5'),
('petkan-thin-pet-sheet-bulk','潔癖な性格の犬で、すぐ取り替えてほしがる。厚手のものより吸収は弱いと認めつつ、値段を気にせず何度も替えられる点を評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10004557/1.1/','rakuten','201535_10004557:20260726:e8ac3620:o20260714:s4'),
('petthree-thin-pet-sheet-bulk','迎えた子犬のトイレトレーニングでシートを大量に使うため、前に役立った同じ商品を再購入した。枚数の割に安いのが助かるとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/','rakuten','364121_10002445:20260313:88916f1c:o20260311:s5'),
('petthree-thin-pet-sheet-bulk','トイプー×ヨーキーのMIXとマルチーズの2頭。薄めで最初は不安だったが、濡れたらすぐ替えるので困っていない。マルチーズは少し濡れただけでも嫌がるので、この枚数と値段はありがたいという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/','rakuten','364121_10002445:20260124:6da5ae3b:o20260120:s5'),
('petthree-thin-pet-sheet-bulk','小型犬2匹の家。汚れているとトイレに入らないので、濡れたらすぐ交換する使い方なら薄さは問題ない。消費が多く、半額クーポンが助かったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/','rakuten','364121_10002445:20260914:6da5ae3b:o20260910:s5'),
('petthree-thin-pet-sheet-bulk','大型犬だと、朝いちばんの多い尿は受け止めきれずに漏れてしまう。日中の1回分なら十分もつとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/','rakuten','364121_10002445:20260618:482b8f69:o20260605:s4'),
('petthree-thin-pet-sheet-bulk','複数の犬にスーパーワイドを使っている。薄いのに吸収がよく、においも気にならない。こまめに替えてトイレを清潔に保てると感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/','rakuten','364121_10002445:20260613:482b8f69:o20260610:s5'),
('petthree-thin-pet-sheet-bulk','体調のすぐれない老犬のため、部屋じゅうに敷いている。おしっこのたびに替えるので、においは気にならないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/','rakuten','364121_10002445:20260610:482b8f69:o20260606:s4'),
('petthree-thin-pet-sheet-bulk','少しでも汚れていると別の場所でしてしまう犬なので、数か所に敷いてこまめに替えている。尿で色が変わって分かりやすく、ほかの商品を試したあとに戻ってきたという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/','rakuten','364121_10002445:20260608:482b8f69:o20260605:s5'),
('petthree-thin-pet-sheet-bulk','チワワは1回の量が少ないので、薄めでも十分。もっと大きな犬なら厚手を選ぶかもしれない、と書き添えている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/364121_10002445/1.1/','rakuten','364121_10002445:20260315:e683d9de:o20260304:s4'),
('petsvillage-thick-charcoal-pet-sheet','1歳過ぎのミニチュアダックス。ケージにワイドを3枚敷き、1枚を5回ほど使ってから捨てる。家族が留守がちなので、消臭と吸収の強いこのシートが欠かせないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/200195_10006727/1.1/','rakuten','200195_10006727:20131226:fc808b24:o20131226:s5'),
('petsvillage-thick-charcoal-pet-sheet','子犬のトイレトレーニング中、粗相の吸い取りに使用。前の店のシートより尿のにおいが気にならなくなった。一方、時間がたつとどこで失敗したか分かりにくいという欠点を挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/200195_10006727/1.1/','rakuten','200195_10006727:20140310:9492f339:o20140224:s5'),
('petsvillage-thick-charcoal-pet-sheet','10kgのフレンチブルドッグ。以前の緑茶入りシーツは歩くと滑っていた。替えてからは外出から戻っても、においが抑えられている気がするそうだ。この体重なら3回分くらいは吸えそうだと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/200195_10006727/1.1/','rakuten','200195_10006727:20101016:9ec3f31a:o20101010:s4'),
('petsvillage-thick-charcoal-pet-sheet','室内で飼う大型犬に近い体格の犬用。一般的なシートより消臭が効く印象だが、シートを掘ったりかじったりする犬だと後片付けが大変になると注意している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/200195_10006727/1.1/','rakuten','200195_10006727:20131125:c69fd1e7:o20071227:s4'),
('petsvillage-thick-charcoal-pet-sheet','子犬が薄型だと足裏を汚していた。厚型にしたら1日25〜30枚が3〜5枚に減り、費用はほぼ同じで足の汚れも改善。消臭の差ははっきり分からず、次は超厚型を試すつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/200195_10006727/1.1/','rakuten','200195_10006727:20110825:482b8f69:o20110811:s4'),
('kocho-neosheet-carbon-dx','薬の影響で水をよく飲み尿の多い大型犬にも、しっかり吸収していると感じている。厚手で、表面が灰色なので部屋で目立ちにくい点も気に入っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/','rakuten','205937_10036773:20250507:69bf9986:o20250425:s4'),
('kocho-neosheet-carbon-dx','4頭飼いで消費は多いが、おしっこのにおいがしないのが気に入っている。ただ、うんちのにおいは残ると正直に書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/','rakuten','205937_10036773:20201219:61e06f7b:o20201210:s5'),
('kocho-neosheet-carbon-dx','チワワが同じ場所に3回しても漏れなかった。厚みがあって消臭力も高いと評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/','rakuten','205937_10036773:20230107:935a7676:o20221221:s5'),
('kocho-neosheet-carbon-dx','1.8kgのポメラニアン。かなり厚手で、2〜3回しても臭いは少なく、踏んでも足裏が濡れなかった。値段がやや高いのが不満点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/','rakuten','205937_10036773:20230219:edb11412:o20230210:s4'),
('kocho-neosheet-carbon-dx','尿量の多い中型犬でも留守番の間をしのげるので、買い続けている。値上げは残念だがシートそのものには満足、という評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/','rakuten','205937_10036773:20220405:1c16ea6e:o20220325:s4'),
('kocho-neosheet-carbon-dx','大きくて薄いスーパーワイドの上に重ねる使い方。中型犬の2回分でも問題なく、冬場もにおいが気にならないと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/','rakuten','205937_10036773:20220104:1c16ea6e:o20211226:s5'),
('kocho-neosheet-carbon-dx','2頭飼いで、このメーカーの炭シートを以前から愛用。新しい商品は前とあまり変わらない印象だが、吸収はほかの製品より上。値段は高めでも使い続けるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/','rakuten','205937_10036773:20200825:b50e2cdf:o20200820:s5'),
('kocho-neosheet-carbon-dx','5kgと3kgの2匹が日中留守番する間の尿をしっかり吸い、足にも付かなかった。炭入りで夏でもにおいが少なく、割安だと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/','rakuten','205937_10036773:20200724:482b8f69:o20200712:s5'),
('kocho-neosheet-carbon-dx','高齢の愛犬に毎日使うので、まとめ買いできて助かった。吸収と消臭のどちらも高いと評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/','rakuten','205937_10036773:20220919:18ff0741:o20220914:s5'),
('kocho-neosheet-carbon-dx','自分の尿をなめる癖がある保護犬。吸収が速いので、なめる音が聞こえなくなった。4袋入りの箱は大きく重いのが難点だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/','rakuten','205937_10036773:20210929:c814ed2c:o20210923:s4'),
('kocho-neosheet-carbon-dx','2匹のうち1匹がこのシートを気に入らず、失敗するようになった。吸収はしっかりしているが、犬にも好みがあると感じたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205937_10036773/1.1/','rakuten','205937_10036773:20210926:6de8e0d5:o20210826:s4')
)
INSERT INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (
  SELECT 1 FROM review_sources x
  WHERE x.source_platform=s.source_platform AND x.source_review_id=s.source_review_id
);

WITH new_sources(product_id,summary,source_type,source_url,source_platform,source_review_id) AS (
VALUES
('unicharm-deosheet-unscented','家族の犬用。小さめのシートをつないで使っていて、商品自体は気に入っている。ただ届いた袋の一つに小さな穴があり、衛生面が心配なので検品をしっかりしてほしいと求めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/','rakuten','211165_10410595:20261206:482b8f69:o20261205:s4'),
('unicharm-deosheet-unscented','2匹の愛犬で頻繁に替えるため、1袋がすぐなくなる。今回は安く買えたので8袋をまとめて購入したという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/','rakuten','211165_10410595:20261101:87723e7c:o20261022:s5'),
('unicharm-deosheet-unscented','いつもは香り付きを買っていたが、無香料を試したら愛犬が迷わずこのシートで用を足した。脚が濡れないところも気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/','rakuten','211165_10410595:20261009:482b8f69:o20260819:s5'),
('unicharm-deosheet-unscented','8歳のトイプードルに長年使っている。吸収力に満足しているので、他社に替える気はないそうだ。ほかの製品と比べたことはないとも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/','rakuten','211165_10410595:20250205:482b8f69:o20250126:s5'),
('unicharm-deosheet-unscented','子犬のころに他社品をいくつか試し、これに落ち着いた。以前より大きさ・厚み・枚数が少し減ったと感じるが、吸収がよく臭いが残らない点を評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/','rakuten','211165_10410595:20191020:d0a3f820:o20191006:s5'),
('unicharm-deosheet-unscented','2匹が子犬のころから使っていて、1日にかなりの枚数を使うので家に買い置きしている。吸収力は良いが、値上がりが続くのが悩みだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/211165_10410595/1.1/','rakuten','211165_10410595:20200201:87723e7c:o20200125:s4'),
('rakuten24-thick-soap-pet-sheet','せっけんの香りがあると、シーツを替えるときの気分が違うという。ただし、犬の尿や便のにおいそのものが消えるわけではないと書いている。品切れが多いので、在庫があるときにまとめて買ったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217176_10113781/1.1/','rakuten','217176_10113781:20220604:f8cf88a0:o20220525:s5'),
('rakuten24-thick-soap-pet-sheet','多頭飼い。量の割に値段が手頃。香りは好みが分かれそうだが本人は嫌いではない。用を足したあと後ろ足でかく犬がいても破れず、吸収も問題ないとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217176_10113781/1.1/','rakuten','217176_10113781:20210530:482b8f69:o20210525:s5'),
('rakuten24-thick-soap-pet-sheet','キャバリア2匹に使用。厚型というより中くらいの厚さで、かさばらずちょうど良い。吸収は比較的速く足跡も付きにくいが、大型犬だと表面が破れるかもしれないと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217176_10113781/1.1/','rakuten','217176_10113781:20200323:b7211c00:o20200216:s5'),
('rakuten24-thick-soap-pet-sheet','5kg弱と7kgのミニチュアダックス2頭。年をとって尿量が増え、薄型から厚型に替えて漏れなくなった。尿の色を見たくて白いシートを選んだという。せっけんの香りは嫌な香りではないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217176_10113781/1.1/','rakuten','217176_10113781:20181213:482b8f69:o20181110:s5'),
('rakuten24-thick-soap-pet-sheet','無香料が売り切れていて、せっけんの香りを選んだ。香りはきつすぎず心地よい。前のシートより表面が滑りにくく、シニア犬に合っていたとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217176_10113781/1.1/','rakuten','217176_10113781:20230604:482b8f69:o20230510:s5'),
('next-washable-pet-sheet','老犬のトイプードル。使い捨てシートは蹴ってぐしゃぐしゃにされていたが、これは何度しても濡れた感じがなく、臭いも少ない。Lを3枚買ったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20260719:6647816b:o20260715:s5'),
('next-washable-pet-sheet','年をとった犬が1階でもトイレできるように、予備としてSサイズを購入。洗って繰り返し使えるのがエコだと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20260531:482b8f69:o20260529:s5'),
('next-washable-pet-sheet','トイプードル2匹でLを使用。乗ってもずれず、漏れもなく、洗ったあとの乾きも早い。うんち用には紙のトイレシートを1枚重ねているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20260207:759fe7d6:o20260201:s4'),
('next-washable-pet-sheet','生後3か月ほどのスタンダードプードル。ベッドに上がるようになり、そこで粗相したのでXLを敷いた。ベッドの幅にぴったり合ったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20260812:7eac9185:o20260809:s5'),
('next-washable-pet-sheet','大型犬の子犬。最初は引っ張ってくしゃくしゃにしたが、だんだんマットの上でするようになった。滑り止めが効き、かじってもほつれない。ただ尿量が多くて吸水が追いつかず、触ると湿っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20261215:482b8f69:o20261204:s4'),
('next-washable-pet-sheet','3頭のうち2頭が足腰の弱った老犬。紙のシーツはずれたり破かれたりしていたが、これはずれも破れもない。洗剤と酸素系漂白剤で洗えば、においも残らないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20261025:482b8f69:o20261012:s5'),
('next-washable-pet-sheet','子犬のケージ用。紙のシートをかじってしまう時期でも、これは吸水がよい。ケージに合うサイズを選べたのも良かったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20260917:8a364e70:o20260915:s5'),
('next-washable-pet-sheet','薬の影響で夜のおしっこが増えたハイシニア犬に、紙のシートと併用している。雨の日に室内で干すなら、脱水を3回ほどかけるのがよいと助言している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20260917:482b8f69:o20260912:s5'),
('next-washable-pet-sheet','1歳過ぎの小型犬がトレーの縁の段差を嫌がっていた。このマットをトレー代わりにして紙シートを重ねたら、ほぼ毎回そこでするようになったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20260917:1f0bb9e9:o20260531:s5'),
('next-washable-pet-sheet','ハイシニアの犬がシートの端でするようになり、下にこのマットを敷いた。多少ずれても床が濡れず、掃除が楽になった。マットに付いた血で、肉球と爪の付け根の傷に気づけたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20260902:482b8f69:o20260827:s5'),
('next-washable-pet-sheet','5か月の柴犬と6歳の先住犬。紙シートを食べてしまういたずらがなくなり、留守中もこの上でしてくれる。洗濯機で脱水しても水が抜けきらず、干すと垂れるのが難点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20260730:482b8f69:o20260721:s4'),
('next-washable-pet-sheet','トイレ以外に、風呂上がりの脱衣所で使っている。犬が滑らず床も濡れず、臭いも残らない点が気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20260729:acf6d35c:o20260727:s5'),
('next-washable-pet-sheet','もうすぐ4歳のトイプードルにM。吸水がよく下への漏れはまったくなかったが、四隅が浮いてくるのが気になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000254/1.1/','rakuten','372877_10000254:20260716:a67d0b94:o20260710:s4'),
('ponpolys-washable-pet-sheet-premier2','留守番中にポリマー入りのシーツを食べてしまう老犬の対策に。尿はすぐ吸い取り、色汚れも水洗いで落ちる。ただ、毎回床に固定する手間が面倒だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/','rakuten','226723_10010780:20260903:482b8f69:o20260720:s4'),
('ponpolys-washable-pet-sheet-premier2','トイレの隅でしてしまう子犬の、床汚れ防止に使っている。手洗いだけだとにおいが残るので、洗濯機でも洗っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/','rakuten','226723_10010780:20260202:8bd45ca7:o20260129:s4'),
('ponpolys-washable-pet-sheet-premier2','一度の量が多い豆柴でも、よく吸う。裏面でも吸水し、かんでもぼろぼろにならないので、留守番中も安心して使えると書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/','rakuten','226723_10010780:20260911:482b8f69:o20260904:s5'),
('ponpolys-washable-pet-sheet-premier2','かみ癖のあるポメラニアンでも破れず、吸収もよい。何度も洗ううちに尿臭は多少残るが、ほかの製品よりは少ないと感じているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/','rakuten','226723_10010780:20260814:b2f716d4:o20260803:s5'),
('ponpolys-washable-pet-sheet-premier2','老犬の介護に使い、紙シーツの下にも敷いている。汚れがさっと落ちて、すぐ乾くので重宝しているとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/','rakuten','226723_10010780:20260321:482b8f69:o20260112:s5'),
('ponpolys-washable-pet-sheet-premier2','16歳のヨーキーが後ろ足が弱ってトイレに間に合わず、周りを濡らすことが増えた。3枚を広げて敷き、今のところ滑る様子はない。吸収や傷み具合はこれから見るとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/','rakuten','226723_10010780:20250528:6bd7d2ba:o20250526:s5'),
('ponpolys-washable-pet-sheet-premier2','粗相が増えたシニア犬のため、以前は床に両面テープで紙シートを貼っていたが見た目が悪かった。こちらは見栄えがよく、時間がたつと粗相の跡も分からなくなる。洗ってもすぐ乾くそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/','rakuten','226723_10010780:20250610:89127275:o20250601:s5'),
('ponpolys-washable-pet-sheet-premier2','いつもトイレを外してフローリングにしていたマルプーの女の子が、このシートの上でするようになった。また買うつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/','rakuten','226723_10010780:20250227:0028a1c1:o20250222:s5'),
('ponpolys-washable-pet-sheet-premier2','小型犬1頭で使用。尿はすぐには吸い込まず、しばらくすると表面がさらっとする。繰り返し使っても吸収が落ちず、1日1回の交換で足り、ゴミが大きく減ったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/','rakuten','226723_10010780:20240312:482b8f69:o20231120:s5'),
('ponpolys-washable-pet-sheet-premier2','15歳と13歳のミニチュアダックス。前足はトレーに乗っても後ろ足がはみ出すため、トレーの下に敷いている。吸収がよく尿臭も気にならず、乾きも早いので3枚買い足したそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/226723_10010780/1.1/','rakuten','226723_10010780:20230801:889c8211:o20230720:s5')
)
INSERT INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (
  SELECT 1 FROM review_sources x
  WHERE x.source_platform=s.source_platform AND x.source_review_id=s.source_review_id
);
