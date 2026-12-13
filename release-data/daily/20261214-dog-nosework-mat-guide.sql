-- 毎日小記事（2026-12-14）：犬のノーズワークマット（/dog-nosework-mat-guide）
-- 変更理由：小記事の商品3件と、楽天市場の公開購入者レビュー21件の要約を追加する（追加のみ）。新カテゴリ dog-nosework。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁）。
-- 犬の判定：本文に犬・愛犬・わんこ・子犬・犬種名などがある投稿だけ。
-- 想定追加件数：products 3 / reviews 21 / review_sources 21。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。
-- 適用済み（Cloudflare接続のD1クエリでINSERTのみ）：reviews 3,331（最大ID 3381）→3,352（3402）、products 269→272、review_sources 1,736→1,757。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('aniviaworks-ninjin-nosework-mat', 'アニビアワークス にんじん畑 ノーズワークマット（約60×80cm・おやつボール付き）', 'dog-nosework', 'https://www.amazon.co.jp/s?k=%E3%82%A2%E3%83%8B%E3%83%93%E3%82%A2%E3%83%AF%E3%83%BC%E3%82%AF%E3%82%B9+%E3%81%AB%E3%82%93%E3%81%98%E3%82%93%E7%95%91+%E3%83%8E%E3%83%BC%E3%82%BA%E3%83%AF%E3%83%BC%E3%82%AF%E3%83%9E%E3%83%83%E3%83%88+%E7%8A%AC&tag=100things-22', 1),
('coremo-nosework-mat-m', 'COREMO＋ ノーズワークマット Mサイズ（約60×100cm・すべり止め付き）', 'dog-nosework', 'https://www.amazon.co.jp/s?k=COREMO+%E3%83%8E%E3%83%BC%E3%82%BA%E3%83%AF%E3%83%BC%E3%82%AF%E3%83%9E%E3%83%83%E3%83%88+%E7%8A%AC+M%E3%82%B5%E3%82%A4%E3%82%BA+60%C3%97100&tag=100things-22', 1),
('nquartet-nosework-mat-30', 'エヌカルテット ノーズワークマット（約30×30cm・野菜パーツ）', 'dog-nosework', 'https://www.amazon.co.jp/s?k=%E3%82%A8%E3%83%8C%E3%82%AB%E3%83%AB%E3%83%86%E3%83%83%E3%83%88+%E3%83%8E%E3%83%BC%E3%82%BA%E3%83%AF%E3%83%BC%E3%82%AF%E3%83%9E%E3%83%83%E3%83%88+%E7%8A%AC+30cm+%E9%87%8E%E8%8F%9C&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('aniviaworks-ninjin-nosework-mat','ジャックラッセルテリア',NULL,NULL,NULL,'おもちゃをすぐ壊してしまうジャックラッセルテリア向けに選んだ。縫い目がしっかりしていて楽しそうに遊び、まだ使えているという。ただし、にんじんの中の笛はあっという間に引っ張り出された。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/412632_10000111/1.1/'),
('aniviaworks-ninjin-nosework-mat','チワワ',NULL,NULL,'puppy','留守番の時間用に、4か月のチワワへ。隠したおやつを一生懸命に探し、音の鳴るパーツでも遊んでいる。探すしぐさがかわいく、買ってよかったと喜んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/412632_10000111/1.1/'),
('aniviaworks-ninjin-nosework-mat',NULL,NULL,NULL,'senior','ボールには関心を示さなかった老犬が、マットとにんじんは気に入った。投げたにんじんを取りに来ることもある。かむうちに笛の部分は壊れたが、消耗品と割り切って満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/412632_10000111/1.1/'),
('aniviaworks-ninjin-nosework-mat',NULL,NULL,NULL,NULL,'愛犬は楽しんでいる。一方で、裏のすべり止めが弱く、遊んでいるうちにマットがずれていくのが気になる。にんじんを差す筒もやわらかくて入れにくいため、星を1つ引いた。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/412632_10000111/1.1/'),
('aniviaworks-ninjin-nosework-mat',NULL,'medium',NULL,NULL,'15kgの中型犬へのプレゼントで、大きさはちょうどよく気に入ってもらえた。おやつを何か所にも隠せて長く遊べる。にんじんを差すフェルト部分は、もう少し丈夫だとうれしいそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/412632_10000111/1.1/'),
('aniviaworks-ninjin-nosework-mat',NULL,NULL,NULL,NULL,'下半身が不自由で車いすを使う犬が、軽いにんじんなら持って来る遊びもできた。おやつを見つけ終わってもにおいを嗅ぎ続け、体を動かすようになったという。ロープはやわらかく、壊れやすそうとも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/412632_10000111/1.1/'),
('aniviaworks-ninjin-nosework-mat',NULL,NULL,NULL,NULL,'届いた時点で縫い糸が一部ほどけ、ちょうの形の飾りも欠けていた。愛犬はにんじんが好きだが、立っている部分にかみついてマットごと引きずってしまう。立つ部分とにんじんの高さに差がほしい、との要望。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/412632_10000111/1.1/'),
('coremo-nosework-mat-m','ミニチュアダックスフンド',NULL,NULL,NULL,'緑内障で目が不自由になったMダックスのために購入。鼻で探す遊びを取り入れてから、少しずつ動くようになったと感じている。ベージュは洗いやすく丈夫そう、とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/337816_10000386/1.1/'),
('coremo-nosework-mat-m',NULL,'small',NULL,NULL,'最初に洗ったら白い糸くずが舞い、乾くまで1日半ほどかかった。小粒のフードでも10分ほど楽しめる。3.7kgの小型犬には広々使えるMサイズだが、乾かしやすさなら小さいほうが楽かもしれない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/337816_10000386/1.1/'),
('coremo-nosework-mat-m',NULL,NULL,NULL,'puppy','大きさと落ち着いた色で選んだ。ボーダーの子犬が掘っても耐えていて、ネットに入れた洗濯機洗いも問題なかった。また買いたいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/337816_10000386/1.1/'),
('coremo-nosework-mat-m','トイプードル',NULL,NULL,NULL,'写真では正方形に見えたMサイズは、届くと長方形だった。7kgの男の子には合う大きさ。おやつが小粒だと夢中になりきれず、布を引っぱって遊ぶ場面も。においが気になったので使う前に洗った。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/337816_10000386/1.1/'),
('coremo-nosework-mat-m',NULL,'small',NULL,NULL,'散歩に出られない日の気晴らし用。2kgの小型犬がかんでも簡単には破れない生地だと感じている。ただMだとすぐ全部見つけてしまうので、次はLにするつもり。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/337816_10000386/1.1/'),
('coremo-nosework-mat-m','トイプードル',NULL,NULL,NULL,'前のノーズワーク用品は1歳のトイプードルには簡単すぎた。こちらは隠し場所が多く、時間をかけて遊べる。その代わり、人が隠す手間と、全部食べ切ったか確かめる手間はかかる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/337816_10000386/1.1/'),
('coremo-nosework-mat-m',NULL,NULL,NULL,NULL,'雨の日の遊びと早食い対策を兼ねて購入。3.6kgの体にはMが合っていて、探す時間を長くしたいならLでもよかったかもしれないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/337816_10000386/1.1/'),
('nquartet-nosework-mat-30','ポメチワ',NULL,NULL,NULL,'使い始めて30分ほどで、にんじんの葉をかみ切られた。飲み込むのが心配なので、にんじんは人が見ているときだけ出すことにした。ほかの野菜は大丈夫そうで、おやつ探しは頑張っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/429912_10000081/1.1/'),
('nquartet-nosework-mat-30',NULL,NULL,NULL,NULL,'鼻の短い1歳の男の子でも、いちばん下に入れたおやつまで見つけて食べている。頭を使う遊びになりそうで、大きさ・色・手ざわりにも満足。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/429912_10000081/1.1/'),
('nquartet-nosework-mat-30','トイプードル',NULL,NULL,NULL,'穴だけでなく、野菜パーツのすき間にもおやつを隠せる。野菜はそれぞれ笛入りで、単品のおもちゃにもなる。散歩に行けない日に活躍。小さな犬には穴が深いかもしれないと指摘している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/429912_10000081/1.1/'),
('nquartet-nosework-mat-30','コーギー',NULL,NULL,NULL,'11歳の女の子が、見せるとすぐ勢いよく野菜を引き抜いて遊び始めた。今では1日1回は出してほしいとせがむほど気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/429912_10000081/1.1/'),
('nquartet-nosework-mat-30',NULL,'small',NULL,NULL,'数か所におやつを隠すと、初日から興味を持って探して食べた。おやつが入っていないときも、くわえて遊んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/429912_10000081/1.1/'),
('nquartet-nosework-mat-30',NULL,NULL,NULL,'puppy','早食い対策と頭の体操をねらって子犬に。はじめは戸惑いながら遊んでいた。いまはドライフードをおやつ代わりに入れていて、ゆっくり食べることにつながればと期待している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/429912_10000081/1.1/'),
('nquartet-nosework-mat-30',NULL,NULL,NULL,'puppy','生後3か月半の子犬にとって初めてのノーズワーク玩具。パーツの一つひとつが気になるようで、長い時間ひとりで遊ぶ。期待していた以上だったそう。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/429912_10000081/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

WITH s(product_id,summary,source_review_id) AS (
VALUES
('aniviaworks-ninjin-nosework-mat','おもちゃをすぐ壊してしまうジャックラッセルテリア向けに選んだ。縫い目がしっかりしていて楽しそうに遊び、まだ使えているという。ただし、にんじんの中の笛はあっという間に引っ張り出された。','412632_10000111:20240824:9c518d82:o20240811:s5'),
('aniviaworks-ninjin-nosework-mat','留守番の時間用に、4か月のチワワへ。隠したおやつを一生懸命に探し、音の鳴るパーツでも遊んでいる。探すしぐさがかわいく、買ってよかったと喜んでいる。','412632_10000111:20261004:5696a75f:o20261001:s5'),
('aniviaworks-ninjin-nosework-mat','ボールには関心を示さなかった老犬が、マットとにんじんは気に入った。投げたにんじんを取りに来ることもある。かむうちに笛の部分は壊れたが、消耗品と割り切って満足している。','412632_10000111:20250118:b78ddf65:o20250114:s5'),
('aniviaworks-ninjin-nosework-mat','愛犬は楽しんでいる。一方で、裏のすべり止めが弱く、遊んでいるうちにマットがずれていくのが気になる。にんじんを差す筒もやわらかくて入れにくいため、星を1つ引いた。','412632_10000111:20240721:482b8f69:o20240610:s4'),
('aniviaworks-ninjin-nosework-mat','15kgの中型犬へのプレゼントで、大きさはちょうどよく気に入ってもらえた。おやつを何か所にも隠せて長く遊べる。にんじんを差すフェルト部分は、もう少し丈夫だとうれしいそうだ。','412632_10000111:20251230:4f012869:o20251216:s4'),
('aniviaworks-ninjin-nosework-mat','下半身が不自由で車いすを使う犬が、軽いにんじんなら持って来る遊びもできた。おやつを見つけ終わってもにおいを嗅ぎ続け、体を動かすようになったという。ロープはやわらかく、壊れやすそうとも書いている。','412632_10000111:20250102:482b8f69:o20241225:s5'),
('aniviaworks-ninjin-nosework-mat','届いた時点で縫い糸が一部ほどけ、ちょうの形の飾りも欠けていた。愛犬はにんじんが好きだが、立っている部分にかみついてマットごと引きずってしまう。立つ部分とにんじんの高さに差がほしい、との要望。','412632_10000111:20240909:482b8f69:o20240905:s4'),
('coremo-nosework-mat-m','緑内障で目が不自由になったMダックスのために購入。鼻で探す遊びを取り入れてから、少しずつ動くようになったと感じている。ベージュは洗いやすく丈夫そう、とのこと。','337816_10000386:20261102:482b8f69:o20261025:s5'),
('coremo-nosework-mat-m','最初に洗ったら白い糸くずが舞い、乾くまで1日半ほどかかった。小粒のフードでも10分ほど楽しめる。3.7kgの小型犬には広々使えるMサイズだが、乾かしやすさなら小さいほうが楽かもしれない。','337816_10000386:20261210:482b8f69:o20261204:s4'),
('coremo-nosework-mat-m','大きさと落ち着いた色で選んだ。ボーダーの子犬が掘っても耐えていて、ネットに入れた洗濯機洗いも問題なかった。また買いたいと書いている。','337816_10000386:20260315:482b8f69:o20260306:s5'),
('coremo-nosework-mat-m','写真では正方形に見えたMサイズは、届くと長方形だった。7kgの男の子には合う大きさ。おやつが小粒だと夢中になりきれず、布を引っぱって遊ぶ場面も。においが気になったので使う前に洗った。','337816_10000386:20230916:d6b79ea4:o20230914:s4'),
('coremo-nosework-mat-m','散歩に出られない日の気晴らし用。2kgの小型犬がかんでも簡単には破れない生地だと感じている。ただMだとすぐ全部見つけてしまうので、次はLにするつもり。','337816_10000386:20210928:858a537b:o20210910:s5'),
('coremo-nosework-mat-m','前のノーズワーク用品は1歳のトイプードルには簡単すぎた。こちらは隠し場所が多く、時間をかけて遊べる。その代わり、人が隠す手間と、全部食べ切ったか確かめる手間はかかる。','337816_10000386:20230128:986c8c5b:o20230120:s5'),
('coremo-nosework-mat-m','雨の日の遊びと早食い対策を兼ねて購入。3.6kgの体にはMが合っていて、探す時間を長くしたいならLでもよかったかもしれないという。','337816_10000386:20230602:807d6432:o20230531:s4'),
('nquartet-nosework-mat-30','使い始めて30分ほどで、にんじんの葉をかみ切られた。飲み込むのが心配なので、にんじんは人が見ているときだけ出すことにした。ほかの野菜は大丈夫そうで、おやつ探しは頑張っている。','429912_10000081:20260911:482b8f69:o20260906:s4'),
('nquartet-nosework-mat-30','鼻の短い1歳の男の子でも、いちばん下に入れたおやつまで見つけて食べている。頭を使う遊びになりそうで、大きさ・色・手ざわりにも満足。','429912_10000081:20260728:b23a931c:o20260717:s5'),
('nquartet-nosework-mat-30','穴だけでなく、野菜パーツのすき間にもおやつを隠せる。野菜はそれぞれ笛入りで、単品のおもちゃにもなる。散歩に行けない日に活躍。小さな犬には穴が深いかもしれないと指摘している。','429912_10000081:20260824:60420f86:o20260815:s5'),
('nquartet-nosework-mat-30','11歳の女の子が、見せるとすぐ勢いよく野菜を引き抜いて遊び始めた。今では1日1回は出してほしいとせがむほど気に入っている。','429912_10000081:20260816:2acfc95a:o20260805:s5'),
('nquartet-nosework-mat-30','数か所におやつを隠すと、初日から興味を持って探して食べた。おやつが入っていないときも、くわえて遊んでいる。','429912_10000081:20261211:15f7f94b:o20261208:s5'),
('nquartet-nosework-mat-30','早食い対策と頭の体操をねらって子犬に。はじめは戸惑いながら遊んでいた。いまはドライフードをおやつ代わりに入れていて、ゆっくり食べることにつながればと期待している。','429912_10000081:20261208:7db82cba:o20261206:s5'),
('nquartet-nosework-mat-30','生後3か月半の子犬にとって初めてのノーズワーク玩具。パーツの一つひとつが気になるようで、長い時間ひとりで遊ぶ。期待していた以上だったそう。','429912_10000081:20260803:709df0d4:o20260727:s5')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);
