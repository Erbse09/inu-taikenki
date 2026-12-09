-- 毎日小記事（2026-12-08）：犬のエリザベスカラー・術後服（/dog-elizabeth-collar-guide）
-- 変更理由：小記事「犬のエリザベスカラー・術後服の選び方」の商品4件と、楽天市場の公開購入者レビュー22件の要約を追加する（追加のみ）。新カテゴリ dog-elizabeth-collar。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目（Cadi 花柄・水玉 全527件中、Vidas 柄入り 全330件中、Cadi サンフラワー＆ライオン 全10件、JS U.S.A 術後服 全26件）。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）22行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列のsha256先頭8桁。表示名が「購入者さん」の投稿は 482b8f69）。
-- 犬の判定：本文に犬種名・体重、または犬に使ったと分かる記述がある投稿だけを対象にした（猫の投稿、犬の記載がない投稿は除外）。
-- 想定追加件数：products 4 / reviews 22 / review_sources 22。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：登録候補すべて（100%）を、別の質問文で出典ページを開き直して照合。投稿日・星・注文日・表示名・犬種・体重・サイズ・内容の要点が一致したものだけを登録。2回の読み取りで食い違った細部は要約から外した（同じ取得ツールのため独立した手段ではない）。
-- 注意：出典ページの各投稿には「さらに表示」のボタンが付いており、取得ツールは本文が最後まで表示されているかを断定できなかった（省略記号はなく、文末は自然に終わっていた）。この点はPRに明記し、運営者の判断を仰ぐ。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が出典ページで読めた本文から作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('cadi-soft-elizabeth-collar', 'Cadi ソフトタイプのエリザベスカラー（花柄・水玉／ポリエステル製）', 'dog-elizabeth-collar', 'https://www.amazon.co.jp/s?k=Cadi+%E3%82%BD%E3%83%95%E3%83%88%E3%82%BF%E3%82%A4%E3%83%97+%E3%82%A8%E3%83%AA%E3%82%B6%E3%83%99%E3%82%B9%E3%82%AB%E3%83%A9%E3%83%BC+%E7%8A%AC&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('vidas-soft-elizabeth-collar', 'ソフトエリザベスカラー（柄入り・マジックテープ式／楽天 Vidas 出品）', 'dog-elizabeth-collar', 'https://www.amazon.co.jp/s?k=%E3%82%BD%E3%83%95%E3%83%88+%E3%82%A8%E3%83%AA%E3%82%B6%E3%83%99%E3%82%B9%E3%82%AB%E3%83%A9%E3%83%BC+%E7%8A%AC+%E3%83%9E%E3%82%B8%E3%83%83%E3%82%AF%E3%83%86%E3%83%BC%E3%83%97+%E6%9F%84&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('cadi-sunflower-lion-elizabeth-collar', 'Cadi エリザベスカラー サンフラワー＆ライオン（ソフトタイプ）', 'dog-elizabeth-collar', 'https://www.amazon.co.jp/s?k=Cadi+%E3%82%A8%E3%83%AA%E3%82%B6%E3%83%99%E3%82%B9%E3%82%AB%E3%83%A9%E3%83%BC+%E3%82%B5%E3%83%B3%E3%83%95%E3%83%A9%E3%83%AF%E3%83%BC+%E3%83%A9%E3%82%A4%E3%82%AA%E3%83%B3+%E7%8A%AC&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('jsusa-dog-surgery-wear', '犬用の術後服（傷舐め防止ウェア／楽天 JS U.S.A 出品・綿95％）', 'dog-elizabeth-collar', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E8%A1%93%E5%BE%8C%E6%9C%8D+%E3%82%A8%E3%83%AA%E3%82%B6%E3%83%99%E3%82%B9%E3%82%AB%E3%83%A9%E3%83%BC+%E3%81%AE%E4%BB%A3%E3%82%8F%E3%82%8A&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('cadi-soft-elizabeth-collar','ポメラニアン','small',NULL,NULL,'2kgのポメラニアンにSサイズ。柔らかく、着け外しを怖がらなかった。届いた時には折り癖がついていたとのこと。舐め防止の効果は絶対ではないと断りつつ、使ってみた感想は前向き。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/'),
('cadi-soft-elizabeth-collar','トイプードル','small',NULL,'size','5kgのトイプードルにLサイズ。ひとつ下のサイズは首がきつかったので余裕のあるLにして、着けたまま寝ることもできた。舐める回数は減ったものの、足先には少し口が届いてしまう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/'),
('cadi-soft-elizabeth-collar','ポメラニアン','small',NULL,'size','5kgのポメラニアンにXL。前足の肉球や後ろ足を舐める癖があり、口が届かないよう大きめを選んだ。犬は外し方を覚えてしまったが、飼い主は根気よくつけ直す日々だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/'),
('cadi-soft-elizabeth-collar','豆柴','small',NULL,'size','6kgの豆柴にLサイズ。サイズはぎりぎりで、やや重たそうに見えた。それでも柔らかいので、寝るときは楽そうに見えるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/'),
('cadi-soft-elizabeth-collar','マルチーズ','small',NULL,NULL,'2.7kgのマルチーズにSサイズ。動物病院でつけられたプラスチック製より使いやすく、柔らかいので寝やすい。歩き回ることも、水を飲むこともできた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/'),
('cadi-soft-elizabeth-collar',NULL,NULL,NULL,NULL,'Mサイズを買ったが、つけた直後に犬が体を震わせたり、物にこすりつけたりして、患部に届いてしまった。形はかわいいと思うものの、おとなしい子でないと難しい商品だと感じた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/'),
('vidas-soft-elizabeth-collar','ミニチュアダックスフンド',NULL,NULL,NULL,'ぽっちゃり体型のミニチュアダックスにLサイズ。柔らかく、水も飲める。マジックテープが「面」でしっかり付く作りが気に入って、リピート購入までしたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/'),
('vidas-soft-elizabeth-collar','フレンチブルドッグ',NULL,NULL,NULL,'視力が落ちたフレンチブルドッグにXLサイズ。つけたままでもいつもどおり散歩ができ、壁や電柱にぶつかった時の衝撃がやわらぐ印象だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/'),
('vidas-soft-elizabeth-collar','プードル','small',NULL,'size','5.5kgのプードルにLサイズ。手術のあとに使った。硬いプラスチック製は嫌がったが、こちらは柔らかく横になれた。Lは大きめだったため、クリップで留めて使った。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/'),
('vidas-soft-elizabeth-collar',NULL,NULL,NULL,NULL,'毛の長い愛犬にSサイズ。かわいくて柔らかい。ただ、マジックテープに毛が巻き込まれて扱いづらく、改善を望む声だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/'),
('vidas-soft-elizabeth-collar','トイプードル','medium',NULL,'size','7.1kgのトイプードルにLサイズ。首まわり31cmで指1本ぶんの余裕があった。ここまで余裕があるなら、3cm小さいサイズでもよかったかもしれない。柄も好みだったとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/'),
('vidas-soft-elizabeth-collar',NULL,NULL,NULL,NULL,'高齢の犬が転んだときに頭をぶつけないよう購入。安く手に入って助かるが、カラーがやや短く、マジックテープも短いので浮きやすいと感じた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/'),
('cadi-sunflower-lion-elizabeth-collar',NULL,NULL,NULL,NULL,'足をかじる癖のある犬のために購入。人の足に突進しても柔らかいので痛くなさそうで、カラーを枕にして寝ている。ただ、柔らかいぶん折れ曲がって足を噛まれることもあり、許容範囲と受け止めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000416/1.1/'),
('cadi-sunflower-lion-elizabeth-collar','ダックスフンド','medium',NULL,'size','9.3kgのダックスにXLサイズ。顔の長い犬種だが足には届かず、舐められなくなった。値段も手頃。裏地が布ならなお良いと思いつつ、水が染みにくいのは長所かもしれないとも書いていた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000416/1.1/'),
('cadi-sunflower-lion-elizabeth-collar','トイプードル',NULL,NULL,NULL,'舐め防止にトイプードルへMサイズを使用。嫌がらずにつけてくれた、という短い感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000416/1.1/'),
('cadi-sunflower-lion-elizabeth-collar','ポメラニアン','small',NULL,NULL,'2.2kgのポメラニアンにSサイズ。歩いていてカラーを踏むことはなく、水やごはんもそのままとれた。洗い替え用にもう1つ買うか迷い中。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000416/1.1/'),
('jsusa-dog-surgery-wear','プードル','small',NULL,'size','2.1kgのプードルの避妊手術用にLサイズ。Mは小さいという評判を見てLにしたので、やや大きめだった。排尿も排便もでき、傷に貼ったテープも外れなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/'),
('jsusa-dog-surgery-wear','トイプードル','small',NULL,'size','2.1kgのトイプードルにMサイズ。デザインはかわいいが、首まわりが窮屈で着せられなかった。あまり伸びず、丈ももう少し長いか、よく伸びる生地だとよかったとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/'),
('jsusa-dog-surgery-wear','シュナウザーミックス','small',NULL,'size','4kgのシュナウザーミックス（女の子）の避妊手術用にXLサイズ。ぴったりだった。注文した色が欠品でオレンジが届いたが、問題なかったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/'),
('jsusa-dog-surgery-wear','チワワ','small',NULL,'size','1.7kgのチワワの去勢後に、エリザベスカラーの代わりとして着せた。着せ脱ぎは楽だったが、2kgまで向けのサイズでもピチピチで、1週間ほどなら問題ないものの、長く使うならワンサイズ上がよさそうとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/'),
('jsusa-dog-surgery-wear','ヨークシャーテリア','small',NULL,NULL,'1.5kgの老犬のヨークシャーテリアにMサイズ。病院の術後服より首が引っ張られず、少し余裕もある。内側のタグがお腹の傷に当たりそうだったので、切り取って洗ってから着せた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/'),
('jsusa-dog-surgery-wear','チワワ','small',NULL,NULL,'4.2kgのロングコートチワワにXLサイズ。少し余裕はあるが脱げずに着せられた。一方で、生地が薄い、糸くずが多い、お腹側に大きなサイズタグが縫い付けてあるといった点が、術後服としては不満だったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/')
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
('cadi-soft-elizabeth-collar','2kgのポメラニアンにSサイズ。柔らかく、着け外しを怖がらなかった。届いた時には折り癖がついていたとのこと。舐め防止の効果は絶対ではないと断りつつ、使ってみた感想は前向き。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/','rakuten','338610_10000233:20260309:482b8f69:o20260305:s5'),
('cadi-soft-elizabeth-collar','5kgのトイプードルにLサイズ。ひとつ下のサイズは首がきつかったので余裕のあるLにして、着けたまま寝ることもできた。舐める回数は減ったものの、足先には少し口が届いてしまう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/','rakuten','338610_10000233:20261123:200c6d08:o20261119:s4'),
('cadi-soft-elizabeth-collar','5kgのポメラニアンにXL。前足の肉球や後ろ足を舐める癖があり、口が届かないよう大きめを選んだ。犬は外し方を覚えてしまったが、飼い主は根気よくつけ直す日々だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/','rakuten','338610_10000233:20261025:5942baa9:o20261016:s5'),
('cadi-soft-elizabeth-collar','6kgの豆柴にLサイズ。サイズはぎりぎりで、やや重たそうに見えた。それでも柔らかいので、寝るときは楽そうに見えるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/','rakuten','338610_10000233:20260707:96c4719a:o20260705:s4'),
('cadi-soft-elizabeth-collar','2.7kgのマルチーズにSサイズ。動物病院でつけられたプラスチック製より使いやすく、柔らかいので寝やすい。歩き回ることも、水を飲むこともできた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/','rakuten','338610_10000233:20260814:482b8f69:o20260624:s4'),
('cadi-soft-elizabeth-collar','Mサイズを買ったが、つけた直後に犬が体を震わせたり、物にこすりつけたりして、患部に届いてしまった。形はかわいいと思うものの、おとなしい子でないと難しい商品だと感じた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000233/1.1/','rakuten','338610_10000233:20260617:fa56d5ba:o20260616:s4'),
('vidas-soft-elizabeth-collar','ぽっちゃり体型のミニチュアダックスにLサイズ。柔らかく、水も飲める。マジックテープが「面」でしっかり付く作りが気に入って、リピート購入までしたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/','rakuten','374371_10000127:20260922:5146f99d:o20260905:s5'),
('vidas-soft-elizabeth-collar','視力が落ちたフレンチブルドッグにXLサイズ。つけたままでもいつもどおり散歩ができ、壁や電柱にぶつかった時の衝撃がやわらぐ印象だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/','rakuten','374371_10000127:20250929:482b8f69:o20250924:s5'),
('vidas-soft-elizabeth-collar','5.5kgのプードルにLサイズ。手術のあとに使った。硬いプラスチック製は嫌がったが、こちらは柔らかく横になれた。Lは大きめだったため、クリップで留めて使った。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/','rakuten','374371_10000127:20250314:482b8f69:o20250228:s5'),
('vidas-soft-elizabeth-collar','毛の長い愛犬にSサイズ。かわいくて柔らかい。ただ、マジックテープに毛が巻き込まれて扱いづらく、改善を望む声だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/','rakuten','374371_10000127:20251208:a9526f76:o20251126:s4'),
('vidas-soft-elizabeth-collar','7.1kgのトイプードルにLサイズ。首まわり31cmで指1本ぶんの余裕があった。ここまで余裕があるなら、3cm小さいサイズでもよかったかもしれない。柄も好みだったとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/','rakuten','374371_10000127:20250220:482b8f69:o20250217:s5'),
('vidas-soft-elizabeth-collar','高齢の犬が転んだときに頭をぶつけないよう購入。安く手に入って助かるが、カラーがやや短く、マジックテープも短いので浮きやすいと感じた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/374371_10000127/1.1/','rakuten','374371_10000127:20220220:482b8f69:o20220211:s4'),
('cadi-sunflower-lion-elizabeth-collar','足をかじる癖のある犬のために購入。人の足に突進しても柔らかいので痛くなさそうで、カラーを枕にして寝ている。ただ、柔らかいぶん折れ曲がって足を噛まれることもあり、許容範囲と受け止めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000416/1.1/','rakuten','338610_10000416:20260907:f96ad9de:o20260808:s5'),
('cadi-sunflower-lion-elizabeth-collar','9.3kgのダックスにXLサイズ。顔の長い犬種だが足には届かず、舐められなくなった。値段も手頃。裏地が布ならなお良いと思いつつ、水が染みにくいのは長所かもしれないとも書いていた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000416/1.1/','rakuten','338610_10000416:20260228:e046ff98:o20260222:s4'),
('cadi-sunflower-lion-elizabeth-collar','舐め防止にトイプードルへMサイズを使用。嫌がらずにつけてくれた、という短い感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000416/1.1/','rakuten','338610_10000416:20260617:5de0777b:o20251024:s5'),
('cadi-sunflower-lion-elizabeth-collar','2.2kgのポメラニアンにSサイズ。歩いていてカラーを踏むことはなく、水やごはんもそのままとれた。洗い替え用にもう1つ買うか迷い中。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/338610_10000416/1.1/','rakuten','338610_10000416:20241022:482b8f69:o20241015:s5'),
('jsusa-dog-surgery-wear','2.1kgのプードルの避妊手術用にLサイズ。Mは小さいという評判を見てLにしたので、やや大きめだった。排尿も排便もでき、傷に貼ったテープも外れなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/','rakuten','372133_10002607:20260220:09600dd6:o20260208:s4'),
('jsusa-dog-surgery-wear','2.1kgのトイプードルにMサイズ。デザインはかわいいが、首まわりが窮屈で着せられなかった。あまり伸びず、丈ももう少し長いか、よく伸びる生地だとよかったとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/','rakuten','372133_10002607:20241115:482b8f69:o20241026:s4'),
('jsusa-dog-surgery-wear','4kgのシュナウザーミックス（女の子）の避妊手術用にXLサイズ。ぴったりだった。注文した色が欠品でオレンジが届いたが、問題なかったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/','rakuten','372133_10002607:20240422:df149e31:o20240415:s5'),
('jsusa-dog-surgery-wear','1.7kgのチワワの去勢後に、エリザベスカラーの代わりとして着せた。着せ脱ぎは楽だったが、2kgまで向けのサイズでもピチピチで、1週間ほどなら問題ないものの、長く使うならワンサイズ上がよさそうとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/','rakuten','372133_10002607:20220710:482b8f69:o20220628:s4'),
('jsusa-dog-surgery-wear','1.5kgの老犬のヨークシャーテリアにMサイズ。病院の術後服より首が引っ張られず、少し余裕もある。内側のタグがお腹の傷に当たりそうだったので、切り取って洗ってから着せた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/','rakuten','372133_10002607:20231010:482b8f69:o20231005:s5'),
('jsusa-dog-surgery-wear','4.2kgのロングコートチワワにXLサイズ。少し余裕はあるが脱げずに着せられた。一方で、生地が薄い、糸くずが多い、お腹側に大きなサイズタグが縫い付けてあるといった点が、術後服としては不満だったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372133_10002607/1.1/','rakuten','372133_10002607:20221208:482b8f69:o20221205:s2')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
