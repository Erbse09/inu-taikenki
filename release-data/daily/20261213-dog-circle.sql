-- 3日ごと本記事（2026-12-13）：犬用サークル・ケージ（/dog-circle）
-- 変更理由：本記事「犬用サークル・ケージを公開口コミで比較」の商品10件と、楽天市場の公開購入者レビュー118件の要約を追加する（追加のみ）。新カテゴリ dog-circle。
-- 出典：各商品の楽天市場レビュー一覧ページ（8商品は1ページ目、Pet館のメッシュサークルとスカンジナビアンペットケージXLは検索で見つかった2ページ目）。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）118行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁）。
-- 犬の判定：本文に犬・愛犬・わんこ・子犬（パピー）・犬種名がある投稿だけ。猫・うさぎに使った投稿、動物が書かれていない投稿は使わない。
-- 想定追加件数：products 10 / reviews 118 / review_sources 118。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：要約候補125行すべてを出典ページで読み直して照合（同じ取得ツールのため独立した確認ではない）。一致118行のみ収録。除外7行＝読み直しで見つからない1、星の数の食い違い2、犬と確認できない2、注文日を確認できない1、犬種の食い違い1。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が、2回の読み取りで一致した内容だけから作成。
-- 適用前後：reviews 3,213（最大ID 3263）→3,331（3381）、products 259→269、review_sources 1,618→1,736（Cloudflare接続のD1クエリでINSERTのみ。review_sources は同じ結合条件で source_url を口コミ側から取る短い形で実行）。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('petkan-folding-mesh-circle', 'Pet館 折りたたみメッシュサークル 屋根付き（八角形・S／M／L）', 'dog-circle', 'https://www.amazon.co.jp/s?k=%E3%83%9A%E3%83%83%E3%83%88%E3%82%B5%E3%83%BC%E3%82%AF%E3%83%AB+%E6%8A%98%E3%82%8A%E3%81%9F%E3%81%9F%E3%81%BF+%E3%83%A1%E3%83%83%E3%82%B7%E3%83%A5+%E5%B1%8B%E6%A0%B9%E4%BB%98%E3%81%8D+%E5%85%AB%E8%A7%92%E5%BD%A2+%E7%8A%AC&tag=100things-22', 1),
('smileprice-octagon-mesh-circle', 'スマイルプライス 折りたたみメッシュサークル 八角形 屋根付き（M90／L114／XL150cm）', 'dog-circle', 'https://www.amazon.co.jp/s?k=%E3%83%9A%E3%83%83%E3%83%88%E3%82%B5%E3%83%BC%E3%82%AF%E3%83%AB+%E6%8A%98%E3%82%8A%E3%81%9F%E3%81%9F%E3%81%BF+%E5%85%AB%E8%A7%92%E5%BD%A2+%E3%83%A1%E3%83%83%E3%82%B7%E3%83%A5+%E5%B1%8B%E6%A0%B9%E4%BB%98%E3%81%8D+90cm+114cm+150cm&tag=100things-22', 1),
('next-steel-pet-circle-12p', 'Nextオンライン スチール製ペットサークル 12枚セット（扉付き・組み替え自由）', 'dog-circle', 'https://www.amazon.co.jp/s?k=%E3%83%9A%E3%83%83%E3%83%88%E3%82%B5%E3%83%BC%E3%82%AF%E3%83%AB+12%E6%9E%9A%E3%82%BB%E3%83%83%E3%83%88+%E3%82%B9%E3%83%81%E3%83%BC%E3%83%AB%E8%A3%BD+%E7%8A%AC+%E6%89%89%E4%BB%98%E3%81%8D+%E7%B5%84%E3%81%BF%E6%9B%BF%E3%81%88&tag=100things-22', 1),
('lifemasters-pet-circle-8p', 'ライフマスターズ ペットサークル 8枚セット（柵の間隔が狭いタイプ・給水器対応あり）', 'dog-circle', 'https://www.amazon.co.jp/s?k=%E3%83%A9%E3%82%A4%E3%83%95%E3%83%9E%E3%82%B9%E3%82%BF%E3%83%BC%E3%82%BA+%E3%83%9A%E3%83%83%E3%83%88%E3%82%B5%E3%83%BC%E3%82%AF%E3%83%AB+8%E6%9E%9A+%E7%8A%AC+%E8%84%B1%E8%B5%B0%E9%98%B2%E6%AD%A2&tag=100things-22', 1),
('garage-collection-clear-panel-fence', 'GARAGE COLLECTION 透明・半透明パネルのペットフェンス（ジョイント式・8枚／13枚）', 'dog-circle', 'https://www.amazon.co.jp/s?k=%E3%83%9A%E3%83%83%E3%83%88%E3%83%95%E3%82%A7%E3%83%B3%E3%82%B9+%E9%80%8F%E6%98%8E+%E3%83%91%E3%83%8D%E3%83%AB+%E3%82%B8%E3%83%A7%E3%82%A4%E3%83%B3%E3%83%88%E5%BC%8F+%E3%83%9A%E3%83%83%E3%83%88%E3%82%B5%E3%83%BC%E3%82%AF%E3%83%AB+50%C3%9750&tag=100things-22', 1),
('scandinavian-pet-design-cage-xl', 'Scandinavian Pet Design スカンジナビアンペットケージXL 6枚セット（スチール）', 'dog-circle', 'https://www.amazon.co.jp/s?k=%E3%82%B9%E3%82%AB%E3%83%B3%E3%82%B8%E3%83%8A%E3%83%93%E3%82%A2%E3%83%B3%E3%83%9A%E3%83%83%E3%83%88%E3%82%B1%E3%83%BC%E3%82%B8+XL+%E7%8A%AC+%E3%82%B5%E3%83%BC%E3%82%AF%E3%83%AB&tag=100things-22', 1),
('citydog-simple-modern-cage', 'CITYDOG シンプルモダンケージ（ミニ／タープ付きセットあり）', 'dog-circle', 'https://www.amazon.co.jp/s?k=CITYDOG+%E3%82%B7%E3%83%B3%E3%83%97%E3%83%AB%E3%83%A2%E3%83%80%E3%83%B3%E3%82%B1%E3%83%BC%E3%82%B8+%E7%8A%AC&tag=100things-22', 1),
('iris-system-circle-sts-1200t', 'アイリスオーヤマ システムサークル トレー付き STS-1200T（スライドドア・屋根あり／なし）', 'dog-circle', 'https://www.amazon.co.jp/s?k=%E3%82%A2%E3%82%A4%E3%83%AA%E3%82%B9%E3%82%AA%E3%83%BC%E3%83%A4%E3%83%9E+%E3%82%B7%E3%82%B9%E3%83%86%E3%83%A0%E3%82%B5%E3%83%BC%E3%82%AF%E3%83%AB+STS-1200T&tag=100things-22', 1),
('iris-room-cage-rkg-700l', 'アイリスオーヤマ ルームケージ RKG-700L（屋根付き・キャスター付き）', 'dog-circle', 'https://www.amazon.co.jp/s?k=%E3%82%A2%E3%82%A4%E3%83%AA%E3%82%B9%E3%82%AA%E3%83%BC%E3%83%A4%E3%83%9E+%E3%83%AB%E3%83%BC%E3%83%A0%E3%82%B1%E3%83%BC%E3%82%B8+RKG-700L&tag=100things-22', 1),
('danimo-wood-cage-toilet-separate', 'DANIMO 木目調ペットケージ トイレ別（仕切り・トイレトレー付き／屋根あり・なし）', 'dog-circle', 'https://www.amazon.co.jp/s?k=DANIMO+%E7%8A%AC+%E3%82%B1%E3%83%BC%E3%82%B8+%E6%9C%A8%E8%A3%BD+%E3%83%88%E3%82%A4%E3%83%AC%E5%88%A5+%E5%B1%8B%E6%A0%B9%E4%BB%98%E3%81%8D+%E4%BB%95%E5%88%87%E3%82%8A&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('petkan-folding-mesh-circle',NULL,NULL,NULL,'toilet negative','よく吐く子なので、中に敷いたシーツで用を足す練習をしている。底をマジックテープで留める部分にすき間が多く、上側のようにファスナーだったら良かったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle','柴犬',NULL,NULL,'travel','9kgの柴犬の女の子を実家に預けるとき、ひもでつながれて不自由そうだったので購入した。ベッドを入れても広さに余裕があり、広げるのも畳むのも簡単だったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle','雑種',NULL,NULL,'senior negative','徘徊が始まった14歳・8kgの雑種に使用。側面のメッシュに顔をこすりつけて目のわきが擦れてしまい、内側にフロアマットを巻くなどの工夫を重ねて使い続けている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle',NULL,'medium',NULL,'senior negative','13.5kgの中型犬で、16歳の外飼いの子。白内障や夜の徘徊が出て購入した。付属の床シートでは足が踏ん張れず、ジョイントマットを八角形に切って敷いたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle','ヨークシャーテリア',NULL,NULL,'senior','2個目の購入。2kgのヨーキー（16歳）がぐるぐる回って壁にぶつかり、顔や目を傷めていた。Lサイズの中で、顔が当たる場所にシーツを張って使っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle','チワワ',NULL,NULL,'multi travel','チワワ2匹用。広げるとトイレもベッドも入り、天井をファスナーで付ければ飛び出しも防げる。メッシュで虫よけにもなり、畳むと小さくなる点を気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle','スパニエル',NULL,NULL,'multi senior negative','12〜13kgのスパニエル4頭が入れるほど広い。子犬たちの散歩中、足の弱った15歳の父犬を待たせるのに使った。底のシートはベルクロ留めだけなので、若い犬には心もとないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle','ダックスフンド',NULL,NULL,'multi travel size','5.3kgと4.0kgのダックス姉妹との旅行用。ベッドとトイレを入れてもゆとりがある。宿の部屋が狭いと邪魔になりそうで、5kg前後ならMでも足りるかもしれないとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle','柴犬',NULL,NULL,'senior negative size','推定16歳の柴犬に夜だけ使い、徘徊の対策になった。軽くて持ち運びやすい一方、作りはそれほど頑丈ではなく、Lサイズは想像より大きかったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle','ヨークシャーテリア','small',NULL,'senior negative','ヨーキーの徘徊対策には便利だった。ただ、出入口のマジックテープの硬い部分が目の縁に当たって出血し、外したら治まった。けがの元になるので改善してほしいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle',NULL,'medium',NULL,'senior size','12kgの中型犬が転んでも、角に頭をぶつけずに済む大きさだった。床にはコルクのジョイントマットを敷いて安定させている。家が狭いとLは場所を取る点が難点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle','柴犬',NULL,NULL,'travel','1歳・15kgの柴犬との旅行で、旅館の部屋で待たせるときに広げた。中でのびのびでき、抜け毛もサークル内にまとまって片付けが楽だった。組み立ても簡単だったようだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('petkan-folding-mesh-circle','ダックスフンド',NULL,NULL,'multi','室内で放して飼っているダックス4頭の、掃除中や犬が苦手な来客時の避難場所に使っている。畳むと家具のすき間にしまえるほど薄くなるのが良いところ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/'),
('smileprice-octagon-mesh-circle','ダックスフンド',NULL,NULL,'multi travel negative','旅行先のケージが狭かったので、多頭飼いのダックス用にXLを用意した。軽くて運びやすく、トイレトレーも入る。開封時は独特のにおいがあり、掘る子がいるので耐久性はこれから見るとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle','シーズー',NULL,NULL,'size','7kgのシーズーにLを選んだ。作りはしっかりしていて持ち運び用の袋も付くが、うちの子には広めだったため、Mも買い足すつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle',NULL,'small',NULL,'senior size negative','16歳の超小型犬にXL。飼い主も中に入れる広さはうれしいが、狭いリビングでは場所を取り、高さがあってまたぐのが大変。畳んでも大きく、最初は広げるのに手こずった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle','チワワ',NULL,NULL,'senior size','17歳のチワワにL。思ったより大きく広さは十分だった。高さはもう少し低いほうが助かるが、中型犬ならこの高さが要るのかもしれない、と書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle',NULL,NULL,NULL,'senior','以前の柵では老犬が角にはまったり乗り越えようとしたりしていたが、このXLにしてからは起きていない。粗相しても床が汚れず、手入れが楽になったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle','チワワ',NULL,NULL,'travel','暴れん坊の3kgのチワワ用で2個目。破れず倒れず、畳めば場所を取らない。クレートとトイレ、水入れを置いても余裕があり、宿での長めの留守番も平気だった。下にレジャーシートを敷くと安心とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle','シェルティ',NULL,NULL,'travel','13kgのシェルティとのキャンプ用にLを購入。大きすぎるかと心配したが、ちょうど良かったという短い感想。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle','マルプー',NULL,NULL,'puppy travel','生後5か月のマルプーと帰省するために購入。作りはしっかりしているのに軽く、畳んで運べる。XLを居間に広げるとトイレもベッドも置けて、子犬には十分すぎる広さだった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle','トイプードル、ミニチュアシュナウザー',NULL,NULL,'multi travel','6kgのトイプードルと7kgのミニチュアシュナウザーの2頭で使用。予想以上にしっかりしており、ベッドと水入れを入れても余裕がある。排泄は外派なのでトイレは入れていない。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle',NULL,'small',NULL,'puppy','小型犬の子犬の留守番用。ベッドとトイレトレーを置いても余裕があり、閉じ込められた感じが少ないのか、出かける前に入れると落ち着いてくつろいでいるという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle',NULL,NULL,NULL,'mischief','家族の食事中、愛犬がテーブルの下で落ちた物を拾うのを防ぐためにMを購入。屋根付きなので飛び出さず、軽くてすぐ畳めるのが便利だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle','トイプードル',NULL,NULL,'negative','3kgのトイプードルにL。畳んだ状態から広げられるか不安だったが、説明書を見ながらできた。底と天井のファスナーを留めるのに少し時間がかかる。ナイロンのにおいは気にならなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle','柴犬',NULL,NULL,'senior negative','目の悪い高齢の柴犬を、家族が出かけている間に安全に過ごさせるため購入。XLでゆったりしていて設置もスムーズだったが、畳むときに少し手間取った。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle','柴犬',NULL,NULL,'senior','寝起きに脚がうまく立たない老いた柴犬用。布団を敷き詰めた中なら転がっても頭をぶつける心配が減った。Lの大きさもちょうど良かったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('smileprice-octagon-mesh-circle','チワワ',NULL,NULL,'travel size','5kgを超える大きめのチワワ。出かけた先で少しの間待ってもらうには、Mで十分な広さだった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/'),
('next-steel-pet-circle-12p',NULL,'small',NULL,NULL,'小型犬が夜と留守番に過ごす場所を広げたくて導入し、十分な広さになった。シンプルで部屋になじむところも評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/'),
('next-steel-pet-circle-12p','柴犬',NULL,NULL,'multi negative','猫を追い回す9歳・13kgの柴犬のために購入。飛び越えず、倒れもしない。おかげで猫たちもリビングに来るようになった。留め具は外しにくいと感じたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/'),
('next-steel-pet-circle-12p','ミニチュアシュナウザー',NULL,NULL,'negative','7kg弱のミニチュアシュナウザー。飛び越えたり倒したりはしない。枚数を選べればよかったのと、一度組むと形を変えるとき外すのが大変なのが不満点。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/'),
('next-steel-pet-circle-12p','柴犬',NULL,NULL,NULL,'2歳・10kgの柴犬（保護犬）用。女性ひとりでも組み立てやすく、扉の開け閉めもスムーズ。部屋になじむ色だと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/'),
('next-steel-pet-circle-12p',NULL,NULL,NULL,'multi puppy','子犬6匹を迎えるために購入した。組み立ては簡単で、大きく広げたりいろいろな形にしたりできる点に満足しているという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/'),
('next-steel-pet-circle-12p',NULL,'small',NULL,'negative','4kg弱の小型犬のサークル用。発送が早く、30分かからずに組み立てられた。一部の溶接が斜めについていたものの、使うのに支障はなさそうとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/'),
('next-steel-pet-circle-12p','ポメラニアン',NULL,NULL,'puppy negative','生後5か月のポメラニアン。飛び跳ねたはずみに柵のすき間へ前脚が挟まり、抜けなくなってパニックに。結束バンドで固定してすき間をふさいだという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/'),
('next-steel-pet-circle-12p','ポメラニアン',NULL,NULL,'negative','2kgの細身のポメラニアンが遊べる広い場所ができ、丈夫さにも満足。ただ黒い滑り止めの部品にバリ（成形のはみ出し）が多く、ほとんど手で処理したという。2〜6枚の追加販売も望んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/'),
('next-steel-pet-circle-12p','豆柴',NULL,NULL,'puppy toilet negative','トイレトレーニング中の8か月・6kgの豆柴。ケージとトイレの場所を広げても戸惑わずに用を足せた。白は思ったよりグレーがかっていて、出入口はやや狭めだったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/'),
('next-steel-pet-circle-12p',NULL,'small',NULL,'negative','小型犬用に10枚で組んだ。形の自由度は高いが、ストッパーを外すときに指が痛くなる。扉がひとりでに閉まってロックされるので洗濯ばさみで止めたら噛み切られ、金属製に替えた。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/'),
('next-steel-pet-circle-12p','ポメラニアン',NULL,NULL,'puppy negative','8か月のポメラニアンの男の子が元気に走れる広さ。ただ柵のすき間に前脚が挟まって2回抜けなくなり、結束バンドで縛ってふさいだ。挟まり防止の工夫がほしいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/'),
('next-steel-pet-circle-12p','ビーグル',NULL,NULL,'negative','8か月・7kgのビーグル。今のところ飛び越えはないが、結束バンドが1本外れていた。フローリングに直に置いているので、遊ぶとサークルごとずれるという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/')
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
('lifemasters-pet-circle-8p','チワワ',NULL,NULL,'puppy negative','2.8kgのチワワの子犬用。折りたたみ式でL字にも組め、扉の開閉もなめらか。給水器対応タイプを選んだが、取り付けられる場所が限られたのが惜しいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/'),
('lifemasters-pet-circle-8p','トイプードル',NULL,NULL,'puppy negative','生後5か月・2.7kgのトイプードルが、上から脱走してしまった。作りは重みがあってしっかりしており色も落ち着いているので、屋根を付けられたらと要望している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/'),
('lifemasters-pet-circle-8p','チワワ',NULL,NULL,'negative','2.8kgのチワワ用。安定感があり部屋になじむ色。位置を動かしたら後付けの滑り止めが外れ、粘着面でマットが黒く汚れてしまったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/'),
('lifemasters-pet-circle-8p','豆柴',NULL,NULL,'puppy','約1kgの黒豆柴の子犬。柵の間隔が狭いのですり抜けず、成犬になっても飛び越えにくそうだと見ている。組み立ても簡単だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/'),
('lifemasters-pet-circle-8p','チワワ',NULL,NULL,'puppy','生後6か月のチワワ用。箱から出して形を整えるだけで設置でき、つや消しの白も気に入っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/'),
('lifemasters-pet-circle-8p','ポメチワ',NULL,NULL,'puppy toilet','5か月のポメチワ。一番狭い柵の間隔を選び、ケージとつなげて使ったら、うんちを踏まなくなった。組み立て済みで届き、すぐ置けたのも良かった点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/'),
('lifemasters-pet-circle-8p','トイプードル',NULL,NULL,'puppy negative','生後100日・1.1kgのトイプードル。金属製で頑丈なので逃げ出せない。一方で本体が重く、トイレまわりの掃除で動かすのがひと苦労だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/'),
('lifemasters-pet-circle-8p','トイプードル',NULL,NULL,'negative','1.12kgのトイプードルでも脱走されなかった。重いぶん、おしっこが漏れたときの掃除は大変。子どもが扉を開け閉めするのは少し心配だと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/'),
('lifemasters-pet-circle-8p','ダックスフンド',NULL,NULL,'multi negative','ダックス2匹の留守番用。重みがあって頼もしい反面、重すぎてひとりでは運べなかったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/'),
('lifemasters-pet-circle-8p',NULL,NULL,NULL,'negative','扉がひとりでに閉まるときの音が大きく、愛犬がびっくりしてしまう。右開きなのも使いにくいと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/'),
('lifemasters-pet-circle-8p',NULL,NULL,NULL,'puppy','1kgに満たない子犬でも問題なく使えている。工具なしで形を変えられる。留め具に不具合が出たが、同梱の工具で直せたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/'),
('garage-collection-clear-panel-fence','チワワ',NULL,NULL,'senior','老犬のチワワ用に、50cm角の半透明パネル8枚をひとりで組んだ。広さは十分で、大人ならまたいで世話ができる高さ。1枚だけ透明パネルにすると中の様子が見やすいと感じた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/280948_10023863/1.1/'),
('garage-collection-clear-panel-fence',NULL,NULL,NULL,'senior','急にシニア犬を預かることになり、間に合わせで購入した。組み立てが簡単で、思ったよりしっかりしていたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/280948_10023863/1.1/'),
('garage-collection-clear-panel-fence','トイプードル',NULL,NULL,'senior negative','18歳のトイプードルに。高さ50cmなので世話のときにまたいで入れるのが便利だった。ただ若いトイプードルは飛び越えてしまうと注意している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/280948_10023863/1.1/'),
('garage-collection-clear-panel-fence',NULL,'small',NULL,'negative','5kgの小型犬のケージの延長として使用。連結部は子犬でも外せるほどで、押せば形が変わる「動く柵」に近い。扉の鍵も簡単に開くのでクリップやひもで留めている。元気な子には勧めないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/280948_10023863/1.1/'),
('garage-collection-clear-panel-fence',NULL,'small',NULL,'negative','6.5kgの小型犬に、70×50cmのパネルで使用。簡単に飛び越えられ、押し倒され、フレームは曲がって折れ、留守中にはパネルを破られた。おとなしく力の弱い子でないと危ないという厳しい評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/280948_10023863/1.1/'),
('scandinavian-pet-design-cage-xl','ミニチュアシュナウザー',NULL,NULL,'assembly','約4.6kgのミニチュアシュナウザーの女の子用。組み立てには苦労したが完成した。しっかりした作りで、色も好みだったという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','トイプードル',NULL,NULL,'puppy assembly','トイプードルの子犬を迎える前に夫婦で組み立て、1時間半かかった。日本語の説明書はあまり詳しくなく、少しゆがむが気にならない程度だという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','トイプードル',NULL,NULL,'size','トイプードルにはXLがちょうど良く、成犬になっても十分な高さがある。組み立ては30分ほどだった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','チワックス',NULL,NULL,'puppy escape','約1.2kgのチワックスの子犬が柵のすき間から抜け出したので、プラスチックの板ですき間をふさいだ。インテリアにはよくなじんでいるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','フレンチブルドッグ',NULL,NULL,'puppy mischief','フレンチブルドッグの子犬用。ワイドトイレ、クレート、ホットカーペットまで入る。噛む力が強い犬には、木製より金属製のほうが安心だと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','チワワ',NULL,NULL,'negative assembly','チワワがおやつにつられて自分から入った。説明書にない取り付け済みの部品があって組み立てに手間取り、角が直角にならず、さびや塗装のはがれもあった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl',NULL,NULL,NULL,'multi negative','先住犬のときに続くリピート購入で、2台並べている。市販の水飲みボトルは柵に取り付けられず、ゴム板をはさんで工夫したという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','プードル',NULL,NULL,'puppy escape','小さなプードルの子犬が柵の間をすり抜けたため、下のほうに塩ビシートかアクリル板を付けて対策した。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','パグ',NULL,NULL,'assembly','7kgの黒パグが快適そうに過ごしている。説明書は分かりにくく、ネットの解説を見て組んだ。ネジを使わない作りなのが良いという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','フレンチブルドッグ',NULL,NULL,'mischief','フレンチブルドッグ用。頑丈で組み立ても簡単だった。給水器用のパーツを一緒に買わなかったのは失敗だったと振り返っている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl',NULL,NULL,NULL,'negative','ほぼ黒い犬に、部屋に合う白を選んだ。組み立ては15分ほど。接合部がゆるみやすく、まっすぐ組むことが大事だと感じた。犬は嫌がっていない。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','シーズー',NULL,NULL,'assembly','シーズー用。スチール製でとても頑丈だと感じている。説明書が分かりにくく、パネルが「く」の字に曲がってつながりやすいので、ひとりでは組み直しに時間がかかった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','柴犬',NULL,NULL,'senior assembly','少しふくよかな10歳の柴犬。ベッドを置いても余裕があり、またがずに入れる扉が決め手だった。組み付け済みの短いパネルの説明がほしいのと、反りやゆがみは調整で直したという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','シュナウザー',NULL,NULL,'puppy negative','シュナウザーの子犬用で、ワイドトイレと寝床が入る。扉が90度までしか開かず、180度開けば便利なのにと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('scandinavian-pet-design-cage-xl','フレンチブルドッグ',NULL,NULL,'puppy mischief','2.5kgのフレンチブルドッグの子犬。金属製なので噛まれてもびくともせず、トイレ・ベッド・遊び場を置ける広さもあるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/'),
('citydog-simple-modern-cage','ビションフリーゼ',NULL,NULL,'puppy escape','3か月・1.5kgのビションフリーゼの子犬用。柵の間隔が狭いタイプが売り切れで通常品にしたところ、場所によって広いすき間から抜け出した。フロアシートを巻いて対処する予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/'),
('citydog-simple-modern-cage',NULL,NULL,NULL,'puppy negative','子犬を迎え、つや消しのブラックをタープ付きで。重さがあるのでジャンプされても動きにくい。扉はしっかり持ち上げないと開かないのが難点だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/'),
('citydog-simple-modern-cage','トイプードル',NULL,NULL,'puppy escape','3か月のトイプードルは体が小さく、柵をすり抜けてしまうので対策が必要。配送中についた傷は、ていねいに交換してもらえたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/'),
('citydog-simple-modern-cage','シュナウザー',NULL,NULL,'puppy escape','生後2か月のシュナウザー。柵の間からすり抜けるので、すき間を埋めるガードが要る。シンプルなデザインはインテリアになじんでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/'),
('citydog-simple-modern-cage','チワワ',NULL,NULL,NULL,'3kgのチワワの成犬用。作りがしっかりしていて高さもあり、飛び出しの心配は少なそう。夏のエアコンの風よけにタープを付けている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/'),
('citydog-simple-modern-cage','豆柴',NULL,NULL,'negative','豆柴用にミニを選んだ。組み立ては簡単で圧迫感もないが、扉の開け閉めが固くてストレスだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/'),
('citydog-simple-modern-cage','トイプードル',NULL,NULL,'puppy escape','生後2か月のトイプードルがすり抜けるので専用シートを買ったが、防ぎきれなかった。百円ショップの網を結束バンドで留めて対応している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/'),
('citydog-simple-modern-cage','シュナウザー',NULL,NULL,'negative','6か月のシュナウザーで問題なく使え、組み立ては5分ほど。ただマットや給水器の取り付け具などを足していくと、費用がかさんだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/'),
('citydog-simple-modern-cage','チワワ',NULL,NULL,'puppy escape','4か月のチワワ。プラスチック部品がひとつ割れたが、付属の予備で直せた。少し広めのすき間から脱走したので、すり抜け防止の対策も要ると感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/')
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
('citydog-simple-modern-cage',NULL,'small',NULL,'puppy escape negative','小型犬の子犬が柵の広いところをすり抜け、別売りのシートを追加した。きれいな長方形にならず、タープがまっすぐ付かないので今はしまっている。マルチケースは重宝しているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/'),
('citydog-simple-modern-cage',NULL,NULL,NULL,'puppy escape negative','初めて迎えた生後2か月の子犬がすり抜けたので、シートを張って様子を見ている。長方形に組めない、タープの横にすき間ができる、紙ホルダーで新しい紙が破れる、と気になる点を挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/'),
('iris-system-circle-sts-1200t','イタリアングレーハウンド',NULL,NULL,NULL,'屋根なしのマットホワイト。フレームが軽く組み立ても簡単で、イタグレが部屋でくつろいでいるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/'),
('iris-system-circle-sts-1200t','柴犬',NULL,NULL,'negative','これから迎える柴犬用。掃除しやすく広さも足りる。フローリングだと犬が走ったときにケージごと滑って動くので、底に滑り止めがあれば、と書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/'),
('iris-system-circle-sts-1200t','ビションフリーゼ',NULL,NULL,'puppy multi toilet','2頭目となる3か月のビションフリーゼ用。トイレトレー2個と寝床を入れても余裕がある。屋根付きにしたので上に物を置けるのも便利だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/'),
('iris-system-circle-sts-1200t','ミニチュアダックスフンド',NULL,NULL,'toilet assembly negative','5kgを超えた6か月のミニチュアダックス（オス）。トイレと寝床を分けられる広さになった。ジョイントが固く、女性2人では組み立てられなかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/'),
('iris-system-circle-sts-1200t',NULL,NULL,NULL,'negative','愛犬用に前の製品から買い替え。スライド式の扉で開け閉めが楽になった。奥行きは前より小さくなり、組み立てでは指が痛くなったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/'),
('iris-system-circle-sts-1200t','マルチーズ',NULL,NULL,'toilet','マルチーズ用。トイレとベッドを置いても余裕があり、組み立ても楽だった。使い始めたばかりなので星はひとつ控えたとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/'),
('iris-system-circle-sts-1200t','マルチーズ',NULL,NULL,NULL,'マルチーズのキャリーケース、トイレマット、ベッドを置いてちょうど良い大きさ。置き場所に合わせて、ドアの向きを変えて組み立てた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/'),
('iris-system-circle-sts-1200t',NULL,NULL,NULL,'puppy toilet negative','生後3か月の子犬のトイレトレーニングに使用。扉の対角の奥にトイレを置くとシートを替えにくいので、横にも扉があればと感じている。もう一回り大きいサイズも欲しいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/'),
('iris-system-circle-sts-1200t',NULL,NULL,NULL,'puppy negative','新しく迎えた子犬のベッドとトイレがちょうど入る大きさ。扉側の柵が1本折れたが交換してもらえた。足元にガードがあればなお良いとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/'),
('iris-system-circle-sts-1200t','チワワ',NULL,NULL,NULL,'大きめに育ったチワワの成犬用。寒い地域なので床にジョイントマットを敷き、冬もご機嫌で過ごしているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/'),
('iris-room-cage-rkg-700l','ペキニーズ',NULL,NULL,'multi negative','保護したペキニーズを迎え、前からいた犬たちのケージも傷んでいたので買いそろえた。値段やサイズ、キャスターには満足だが、ゆがみや傷が多かったので星4。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l','チワワ',NULL,NULL,'multi senior','チワワの多頭飼いで、1頭が老犬になったのをきっかけに購入。トイレとベッドが収まるコンパクトさで、リビングに2つ並べても圧迫感が少ないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l','ミニチュアダックスフンド',NULL,NULL,'multi negative','ミニチュアダックスのオスばかりの多頭飼い。短い留守番や食事に使い、落ち着いて食べられてけんか防止にもなった。キャスターのストッパーがなく、扉が引き戸でないのは残念とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l','ミニチュアシュナウザー',NULL,NULL,NULL,'夜に体調を崩すことがあったミニチュアシュナウザー。様子が見えるようクレートから替えたら、体を伸ばして寝るようになった。マンションでも置ける小さめのサイズだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l','チワワ',NULL,NULL,'negative','チワワ用。扉のロックと天板の開け閉めがスムーズで、キャスター付きなので掃除で動かすのも楽。ペットシーツ押さえがスチールなので、さびが心配だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l','ミニチュアダックスフンド',NULL,NULL,NULL,'ミニチュアダックスの外出時だけに使う。屋根付きで場所を取らず、組み立ても簡単だったので満足しているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l','ダックスフンド',NULL,NULL,'mischief','生後10か月のダックスが留守中にいたずらするので、留守番用に。歯が強い子だが丈夫で壊されなかった。帰宅すると少しずれていたが、本人はのんびり眠っていたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l','ビションフリーゼ',NULL,NULL,'puppy negative','ビションフリーゼの子犬にちょうど良い小ささで、軽くキャスターで動かしやすい。扉の網にすき間があるのは不備に感じ、その分を評価から引いたと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l','チワワ',NULL,NULL,'toilet','チワワの女の子用。トイレとベッドを小さく加工して中に収めた。明るい色でシンプル、組み立ても簡単だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l','ミニチュアピンシャー',NULL,NULL,NULL,'4kg近いミニピンに高さも幅もちょうど良く、中で落ち着いている様子だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l','タイニープードル',NULL,NULL,NULL,'3kgのタイニープードルにちょうど良い大きさ。キャスター付きで移動が楽なのが良いところ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l',NULL,NULL,NULL,'negative','扉が固定式ではなかったのが誤算だった。わんちゃんが大きくなったら別の商品を買うつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('iris-room-cage-rkg-700l','チワワ',NULL,NULL,'size','うちのチワワには少し小さめだったが、値段の割に良い品だという評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/'),
('danimo-wood-cage-toilet-separate','マルプー',NULL,NULL,'puppy toilet','マルプーの子犬に屋根なしのL。トイレと居場所が分かれていて、少し大きめでも初日からトイレの場所を覚えたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate',NULL,'small',NULL,'puppy assembly negative','小型犬の子犬にはMで十分な広さ。ただジョイントが固くて男手が必要で、はまらない箇所や木枠の段差が残り、扉も固い。今は問題なく使っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate','マルプー',NULL,NULL,'puppy toilet negative','3か月のマルプーにMは少し広め。トイレが別室なのは良いが、作りに雑な所があり、中の仕切りをどこで留めるのか分かりにくかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate','キャバリア',NULL,NULL,'assembly','6か月のキャバリア用に屋根付きを。大きさとデザインは気に入ったが、組み立てに1時間以上かかった。このサイズに合うケージカバーがあればうれしいとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate','ポメラニアン',NULL,NULL,'assembly negative size','大きめのポメラニアン。ひとりで組めたが、ジョイントがはまりにくく手が痛くなった。重さがあってずれない一方、110cm幅では少し狭く、百円ショップのワイヤーネットで広げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate',NULL,NULL,NULL,'puppy toilet negative','大きくなる見込みの小型犬種の子犬。教えなくても中のトイレで用を足せた。プラスチック部品が付けにくく、底板は子犬には滑りやすいので別の板に替えたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate','ポメコギ',NULL,NULL,'assembly','7kgのポメコギにちょうど良いサイズ。店頭より安く色も選べる。組み立ての説明に分かりにくい所があったが、値段を考えれば許せる範囲だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate','チワックス',NULL,NULL,'assembly negative','チワックス用に屋根付きのM。トイレとの仕切り柵が固定できず、組み立てに時間がかかった。作りはしっかりしていて安く買えたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate','ポメラニアン',NULL,NULL,'toilet','ポメラニアン用。トイレが別の部屋になっているので、しつけがしやすかった。娘と一緒に組み立て、分かりやすかったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate','豆柴',NULL,NULL,'puppy','2か月の豆柴用。屋根なしが売り切れで屋根付きを買った。ひとりで簡単に組め、作りもしっかり。跳ぶ力が強いので、後から屋根を付けるつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate','コーギー',NULL,NULL,'puppy mischief','3か月のコーギーのいたずら対策に屋根付きのLを選んだ（今は屋根を外している）。2人で30分かからずに組み立てられた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate',NULL,NULL,NULL,'puppy negative','目の弱い子犬用。組み立ては簡単だったが、トイレトレーが扉に引っかかって引き出しにくいのが残念だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/'),
('danimo-wood-cage-toilet-separate','マルプー',NULL,NULL,'toilet assembly','留守番の多いマルプーのため、広めのLを選んだ。組み立ては大変だったが、ナチュラルな色が部屋になじみ、トイレを分けられる点も良かったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/')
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
('petkan-folding-mesh-circle','よく吐く子なので、中に敷いたシーツで用を足す練習をしている。底をマジックテープで留める部分にすき間が多く、上側のようにファスナーだったら良かったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20250206:482b8f69:o20250128:s4'),
('petkan-folding-mesh-circle','9kgの柴犬の女の子を実家に預けるとき、ひもでつながれて不自由そうだったので購入した。ベッドを入れても広さに余裕があり、広げるのも畳むのも簡単だったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20250112:482b8f69:o20250110:s5'),
('petkan-folding-mesh-circle','徘徊が始まった14歳・8kgの雑種に使用。側面のメッシュに顔をこすりつけて目のわきが擦れてしまい、内側にフロアマットを巻くなどの工夫を重ねて使い続けている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20150322:482b8f69:o20150311:s5'),
('petkan-folding-mesh-circle','13.5kgの中型犬で、16歳の外飼いの子。白内障や夜の徘徊が出て購入した。付属の床シートでは足が踏ん張れず、ジョイントマットを八角形に切って敷いたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20120908:00a7c874:o20120828:s5'),
('petkan-folding-mesh-circle','2個目の購入。2kgのヨーキー（16歳）がぐるぐる回って壁にぶつかり、顔や目を傷めていた。Lサイズの中で、顔が当たる場所にシーツを張って使っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20130314:482b8f69:o20130305:s5'),
('petkan-folding-mesh-circle','チワワ2匹用。広げるとトイレもベッドも入り、天井をファスナーで付ければ飛び出しも防げる。メッシュで虫よけにもなり、畳むと小さくなる点を気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20100531:3c26e2a6:o20100506:s5'),
('petkan-folding-mesh-circle','12〜13kgのスパニエル4頭が入れるほど広い。子犬たちの散歩中、足の弱った15歳の父犬を待たせるのに使った。底のシートはベルクロ留めだけなので、若い犬には心もとないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20130707:2bf0b598:o20130701:s5'),
('petkan-folding-mesh-circle','5.3kgと4.0kgのダックス姉妹との旅行用。ベッドとトイレを入れてもゆとりがある。宿の部屋が狭いと邪魔になりそうで、5kg前後ならMでも足りるかもしれないとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20120822:482b8f69:o20120817:s5'),
('petkan-folding-mesh-circle','推定16歳の柴犬に夜だけ使い、徘徊の対策になった。軽くて持ち運びやすい一方、作りはそれほど頑丈ではなく、Lサイズは想像より大きかったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20130321:67cfe8eb:o20130309:s5'),
('petkan-folding-mesh-circle','ヨーキーの徘徊対策には便利だった。ただ、出入口のマジックテープの硬い部分が目の縁に当たって出血し、外したら治まった。けがの元になるので改善してほしいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20160922:482b8f69:o20160907:s4'),
('petkan-folding-mesh-circle','12kgの中型犬が転んでも、角に頭をぶつけずに済む大きさだった。床にはコルクのジョイントマットを敷いて安定させている。家が狭いとLは場所を取る点が難点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20130324:f3acfc9c:o20130316:s5'),
('petkan-folding-mesh-circle','1歳・15kgの柴犬との旅行で、旅館の部屋で待たせるときに広げた。中でのびのびでき、抜け毛もサークル内にまとまって片付けが楽だった。組み立ても簡単だったようだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20100809:3f704cbf:o20100728:s5'),
('petkan-folding-mesh-circle','室内で放して飼っているダックス4頭の、掃除中や犬が苦手な来客時の避難場所に使っている。畳むと家具のすき間にしまえるほど薄くなるのが良いところ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10010416/2.1/','rakuten','201535_10010416:20110207:7914e52b:o20101215:s5'),
('smileprice-octagon-mesh-circle','旅行先のケージが狭かったので、多頭飼いのダックス用にXLを用意した。軽くて運びやすく、トイレトレーも入る。開封時は独特のにおいがあり、掘る子がいるので耐久性はこれから見るとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20260530:482b8f69:o20260527:s4'),
('smileprice-octagon-mesh-circle','7kgのシーズーにLを選んだ。作りはしっかりしていて持ち運び用の袋も付くが、うちの子には広めだったため、Mも買い足すつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20261018:482b8f69:o20260922:s5'),
('smileprice-octagon-mesh-circle','16歳の超小型犬にXL。飼い主も中に入れる広さはうれしいが、狭いリビングでは場所を取り、高さがあってまたぐのが大変。畳んでも大きく、最初は広げるのに手こずった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20261123:482b8f69:o20261105:s4'),
('smileprice-octagon-mesh-circle','17歳のチワワにL。思ったより大きく広さは十分だった。高さはもう少し低いほうが助かるが、中型犬ならこの高さが要るのかもしれない、と書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20261025:331256f7:o20261021:s4'),
('smileprice-octagon-mesh-circle','以前の柵では老犬が角にはまったり乗り越えようとしたりしていたが、このXLにしてからは起きていない。粗相しても床が汚れず、手入れが楽になったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20261001:482b8f69:o20260929:s5'),
('smileprice-octagon-mesh-circle','暴れん坊の3kgのチワワ用で2個目。破れず倒れず、畳めば場所を取らない。クレートとトイレ、水入れを置いても余裕があり、宿での長めの留守番も平気だった。下にレジャーシートを敷くと安心とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20260617:ce7ca2f0:o20260602:s5'),
('smileprice-octagon-mesh-circle','13kgのシェルティとのキャンプ用にLを購入。大きすぎるかと心配したが、ちょうど良かったという短い感想。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20260507:482b8f69:o20260425:s5'),
('smileprice-octagon-mesh-circle','生後5か月のマルプーと帰省するために購入。作りはしっかりしているのに軽く、畳んで運べる。XLを居間に広げるとトイレもベッドも置けて、子犬には十分すぎる広さだった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20260430:9196e313:o20260426:s5'),
('smileprice-octagon-mesh-circle','6kgのトイプードルと7kgのミニチュアシュナウザーの2頭で使用。予想以上にしっかりしており、ベッドと水入れを入れても余裕がある。排泄は外派なのでトイレは入れていない。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20260129:9cf4576e:o20260126:s5'),
('smileprice-octagon-mesh-circle','小型犬の子犬の留守番用。ベッドとトイレトレーを置いても余裕があり、閉じ込められた感じが少ないのか、出かける前に入れると落ち着いてくつろいでいるという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20261203:6a73660f:o20261117:s5'),
('smileprice-octagon-mesh-circle','家族の食事中、愛犬がテーブルの下で落ちた物を拾うのを防ぐためにMを購入。屋根付きなので飛び出さず、軽くてすぐ畳めるのが便利だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20261118:b75b9143:o20261115:s5'),
('smileprice-octagon-mesh-circle','3kgのトイプードルにL。畳んだ状態から広げられるか不安だったが、説明書を見ながらできた。底と天井のファスナーを留めるのに少し時間がかかる。ナイロンのにおいは気にならなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20261102:8460a3fe:o20261027:s4'),
('smileprice-octagon-mesh-circle','目の悪い高齢の柴犬を、家族が出かけている間に安全に過ごさせるため購入。XLでゆったりしていて設置もスムーズだったが、畳むときに少し手間取った。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20261107:482b8f69:o20261101:s4'),
('smileprice-octagon-mesh-circle','寝起きに脚がうまく立たない老いた柴犬用。布団を敷き詰めた中なら転がっても頭をぶつける心配が減った。Lの大きさもちょうど良かったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20260812:eb53be26:o20260803:s5'),
('smileprice-octagon-mesh-circle','5kgを超える大きめのチワワ。出かけた先で少しの間待ってもらうには、Mで十分な広さだった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/221746_10061086/1.1/','rakuten','221746_10061086:20260811:a7e21968:o20260807:s5'),
('next-steel-pet-circle-12p','小型犬が夜と留守番に過ごす場所を広げたくて導入し、十分な広さになった。シンプルで部屋になじむところも評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20261109:9a6803cf:o20261030:s5'),
('next-steel-pet-circle-12p','猫を追い回す9歳・13kgの柴犬のために購入。飛び越えず、倒れもしない。おかげで猫たちもリビングに来るようになった。留め具は外しにくいと感じたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20260524:475a1a6b:o20260510:s5'),
('next-steel-pet-circle-12p','7kg弱のミニチュアシュナウザー。飛び越えたり倒したりはしない。枚数を選べればよかったのと、一度組むと形を変えるとき外すのが大変なのが不満点。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20260308:23013281:o20260301:s5'),
('next-steel-pet-circle-12p','2歳・10kgの柴犬（保護犬）用。女性ひとりでも組み立てやすく、扉の開け閉めもスムーズ。部屋になじむ色だと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20260802:41114310:o20260723:s5'),
('next-steel-pet-circle-12p','子犬6匹を迎えるために購入した。組み立ては簡単で、大きく広げたりいろいろな形にしたりできる点に満足しているという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20260329:59eac0cc:o20260319:s5'),
('next-steel-pet-circle-12p','4kg弱の小型犬のサークル用。発送が早く、30分かからずに組み立てられた。一部の溶接が斜めについていたものの、使うのに支障はなさそうとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20251227:482b8f69:o20251225:s4'),
('next-steel-pet-circle-12p','生後5か月のポメラニアン。飛び跳ねたはずみに柵のすき間へ前脚が挟まり、抜けなくなってパニックに。結束バンドで固定してすき間をふさいだという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20261104:b415299c:o20261103:s4'),
('next-steel-pet-circle-12p','2kgの細身のポメラニアンが遊べる広い場所ができ、丈夫さにも満足。ただ黒い滑り止めの部品にバリ（成形のはみ出し）が多く、ほとんど手で処理したという。2〜6枚の追加販売も望んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20261212:482b8f69:o20261205:s5'),
('next-steel-pet-circle-12p','トイレトレーニング中の8か月・6kgの豆柴。ケージとトイレの場所を広げても戸惑わずに用を足せた。白は思ったよりグレーがかっていて、出入口はやや狭めだったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20260813:76a9e83f:o20260809:s4'),
('next-steel-pet-circle-12p','小型犬用に10枚で組んだ。形の自由度は高いが、ストッパーを外すときに指が痛くなる。扉がひとりでに閉まってロックされるので洗濯ばさみで止めたら噛み切られ、金属製に替えた。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20260809:53c473a3:o20260803:s5'),
('next-steel-pet-circle-12p','8か月のポメラニアンの男の子が元気に走れる広さ。ただ柵のすき間に前脚が挟まって2回抜けなくなり、結束バンドで縛ってふさいだ。挟まり防止の工夫がほしいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20260807:6d9cf74e:o20260728:s4'),
('next-steel-pet-circle-12p','8か月・7kgのビーグル。今のところ飛び越えはないが、結束バンドが1本外れていた。フローリングに直に置いているので、遊ぶとサークルごとずれるという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/372877_10000236/1.1/','rakuten','372877_10000236:20260414:25aa87e4:o20260405:s4')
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
('lifemasters-pet-circle-8p','2.8kgのチワワの子犬用。折りたたみ式でL字にも組め、扉の開閉もなめらか。給水器対応タイプを選んだが、取り付けられる場所が限られたのが惜しいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/','rakuten','407822_10000106:20261119:f82bab2e:o20261110:s4'),
('lifemasters-pet-circle-8p','生後5か月・2.7kgのトイプードルが、上から脱走してしまった。作りは重みがあってしっかりしており色も落ち着いているので、屋根を付けられたらと要望している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/','rakuten','407822_10000106:20261122:2830ca4d:o20261120:s4'),
('lifemasters-pet-circle-8p','2.8kgのチワワ用。安定感があり部屋になじむ色。位置を動かしたら後付けの滑り止めが外れ、粘着面でマットが黒く汚れてしまったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/','rakuten','407822_10000106:20260606:6e122662:o20260530:s5'),
('lifemasters-pet-circle-8p','約1kgの黒豆柴の子犬。柵の間隔が狭いのですり抜けず、成犬になっても飛び越えにくそうだと見ている。組み立ても簡単だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/','rakuten','407822_10000106:20260625:482b8f69:o20260614:s5'),
('lifemasters-pet-circle-8p','生後6か月のチワワ用。箱から出して形を整えるだけで設置でき、つや消しの白も気に入っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/','rakuten','407822_10000106:20260617:b89216f3:o20260614:s5'),
('lifemasters-pet-circle-8p','5か月のポメチワ。一番狭い柵の間隔を選び、ケージとつなげて使ったら、うんちを踏まなくなった。組み立て済みで届き、すぐ置けたのも良かった点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/','rakuten','407822_10000106:20260821:185a3806:o20260708:s5'),
('lifemasters-pet-circle-8p','生後100日・1.1kgのトイプードル。金属製で頑丈なので逃げ出せない。一方で本体が重く、トイレまわりの掃除で動かすのがひと苦労だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/','rakuten','407822_10000106:20260410:2ad89e16:o20260408:s5'),
('lifemasters-pet-circle-8p','1.12kgのトイプードルでも脱走されなかった。重いぶん、おしっこが漏れたときの掃除は大変。子どもが扉を開け閉めするのは少し心配だと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/','rakuten','407822_10000106:20261004:bffacaef:o20260910:s4'),
('lifemasters-pet-circle-8p','ダックス2匹の留守番用。重みがあって頼もしい反面、重すぎてひとりでは運べなかったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/','rakuten','407822_10000106:20260414:c25338cd:o20260409:s4'),
('lifemasters-pet-circle-8p','扉がひとりでに閉まるときの音が大きく、愛犬がびっくりしてしまう。右開きなのも使いにくいと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/','rakuten','407822_10000106:20260111:d2bf2d6f:o20251220:s4'),
('lifemasters-pet-circle-8p','1kgに満たない子犬でも問題なく使えている。工具なしで形を変えられる。留め具に不具合が出たが、同梱の工具で直せたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/407822_10000106/1.1/','rakuten','407822_10000106:20260714:482b8f69:o20260713:s5'),
('garage-collection-clear-panel-fence','老犬のチワワ用に、50cm角の半透明パネル8枚をひとりで組んだ。広さは十分で、大人ならまたいで世話ができる高さ。1枚だけ透明パネルにすると中の様子が見やすいと感じた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/280948_10023863/1.1/','rakuten','280948_10023863:20260225:8b6b2af8:o20260219:s5'),
('garage-collection-clear-panel-fence','急にシニア犬を預かることになり、間に合わせで購入した。組み立てが簡単で、思ったよりしっかりしていたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/280948_10023863/1.1/','rakuten','280948_10023863:20250608:b2a7c86c:o20250601:s5'),
('garage-collection-clear-panel-fence','18歳のトイプードルに。高さ50cmなので世話のときにまたいで入れるのが便利だった。ただ若いトイプードルは飛び越えてしまうと注意している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/280948_10023863/1.1/','rakuten','280948_10023863:20250420:a118452d:o20250410:s4'),
('garage-collection-clear-panel-fence','5kgの小型犬のケージの延長として使用。連結部は子犬でも外せるほどで、押せば形が変わる「動く柵」に近い。扉の鍵も簡単に開くのでクリップやひもで留めている。元気な子には勧めないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/280948_10023863/1.1/','rakuten','280948_10023863:20260615:d95b64ed:o20260519:s3'),
('garage-collection-clear-panel-fence','6.5kgの小型犬に、70×50cmのパネルで使用。簡単に飛び越えられ、押し倒され、フレームは曲がって折れ、留守中にはパネルを破られた。おとなしく力の弱い子でないと危ないという厳しい評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/280948_10023863/1.1/','rakuten','280948_10023863:20260113:482b8f69:o20251223:s1'),
('scandinavian-pet-design-cage-xl','約4.6kgのミニチュアシュナウザーの女の子用。組み立てには苦労したが完成した。しっかりした作りで、色も好みだったという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20160212:10b4b9ba:o20160201:s5'),
('scandinavian-pet-design-cage-xl','トイプードルの子犬を迎える前に夫婦で組み立て、1時間半かかった。日本語の説明書はあまり詳しくなく、少しゆがむが気にならない程度だという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20190408:f785052c:o20190401:s5'),
('scandinavian-pet-design-cage-xl','トイプードルにはXLがちょうど良く、成犬になっても十分な高さがある。組み立ては30分ほどだった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20180105:4772cfed:o20180101:s5'),
('scandinavian-pet-design-cage-xl','約1.2kgのチワックスの子犬が柵のすき間から抜け出したので、プラスチックの板ですき間をふさいだ。インテリアにはよくなじんでいるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20200412:482b8f69:o20200330:s5'),
('scandinavian-pet-design-cage-xl','フレンチブルドッグの子犬用。ワイドトイレ、クレート、ホットカーペットまで入る。噛む力が強い犬には、木製より金属製のほうが安心だと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20151230:482b8f69:o20151205:s5'),
('scandinavian-pet-design-cage-xl','チワワがおやつにつられて自分から入った。説明書にない取り付け済みの部品があって組み立てに手間取り、角が直角にならず、さびや塗装のはがれもあった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20200125:07457c40:o20200121:s4'),
('scandinavian-pet-design-cage-xl','先住犬のときに続くリピート購入で、2台並べている。市販の水飲みボトルは柵に取り付けられず、ゴム板をはさんで工夫したという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20180321:482b8f69:o20180318:s5'),
('scandinavian-pet-design-cage-xl','小さなプードルの子犬が柵の間をすり抜けたため、下のほうに塩ビシートかアクリル板を付けて対策した。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20211024:482b8f69:o20211013:s5'),
('scandinavian-pet-design-cage-xl','7kgの黒パグが快適そうに過ごしている。説明書は分かりにくく、ネットの解説を見て組んだ。ネジを使わない作りなのが良いという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20210609:11990eac:o20210605:s5'),
('scandinavian-pet-design-cage-xl','フレンチブルドッグ用。頑丈で組み立ても簡単だった。給水器用のパーツを一緒に買わなかったのは失敗だったと振り返っている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20190329:302f2997:o20190328:s5'),
('scandinavian-pet-design-cage-xl','ほぼ黒い犬に、部屋に合う白を選んだ。組み立ては15分ほど。接合部がゆるみやすく、まっすぐ組むことが大事だと感じた。犬は嫌がっていない。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20161026:55b9e99e:o20161022:s4'),
('scandinavian-pet-design-cage-xl','シーズー用。スチール製でとても頑丈だと感じている。説明書が分かりにくく、パネルが「く」の字に曲がってつながりやすいので、ひとりでは組み直しに時間がかかった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20190517:654760ee:o20190515:s5'),
('scandinavian-pet-design-cage-xl','少しふくよかな10歳の柴犬。ベッドを置いても余裕があり、またがずに入れる扉が決め手だった。組み付け済みの短いパネルの説明がほしいのと、反りやゆがみは調整で直したという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20181101:c8aad67a:o20181029:s4'),
('scandinavian-pet-design-cage-xl','シュナウザーの子犬用で、ワイドトイレと寝床が入る。扉が90度までしか開かず、180度開けば便利なのにと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20170327:482b8f69:o20170314:s4'),
('scandinavian-pet-design-cage-xl','2.5kgのフレンチブルドッグの子犬。金属製なので噛まれてもびくともせず、トイレ・ベッド・遊び場を置ける広さもあるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/229140_10009687/2.1/','rakuten','229140_10009687:20170218:482b8f69:o20170215:s5'),
('citydog-simple-modern-cage','3か月・1.5kgのビションフリーゼの子犬用。柵の間隔が狭いタイプが売り切れで通常品にしたところ、場所によって広いすき間から抜け出した。フロアシートを巻いて対処する予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/','rakuten','383249_10000128:20260519:482b8f69:o20260405:s5'),
('citydog-simple-modern-cage','子犬を迎え、つや消しのブラックをタープ付きで。重さがあるのでジャンプされても動きにくい。扉はしっかり持ち上げないと開かないのが難点だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/','rakuten','383249_10000128:20260907:6c6f697e:o20260821:s5'),
('citydog-simple-modern-cage','3か月のトイプードルは体が小さく、柵をすり抜けてしまうので対策が必要。配送中についた傷は、ていねいに交換してもらえたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/','rakuten','383249_10000128:20250830:d548376d:o20250813:s5'),
('citydog-simple-modern-cage','生後2か月のシュナウザー。柵の間からすり抜けるので、すき間を埋めるガードが要る。シンプルなデザインはインテリアになじんでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/','rakuten','383249_10000128:20250423:482b8f69:o20250422:s5'),
('citydog-simple-modern-cage','3kgのチワワの成犬用。作りがしっかりしていて高さもあり、飛び出しの心配は少なそう。夏のエアコンの風よけにタープを付けている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/','rakuten','383249_10000128:20250315:482b8f69:o20250311:s5'),
('citydog-simple-modern-cage','豆柴用にミニを選んだ。組み立ては簡単で圧迫感もないが、扉の開け閉めが固くてストレスだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/','rakuten','383249_10000128:20240730:482b8f69:o20240725:s5'),
('citydog-simple-modern-cage','生後2か月のトイプードルがすり抜けるので専用シートを買ったが、防ぎきれなかった。百円ショップの網を結束バンドで留めて対応している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/','rakuten','383249_10000128:20230611:9f3bb162:o20230530:s4'),
('citydog-simple-modern-cage','6か月のシュナウザーで問題なく使え、組み立ては5分ほど。ただマットや給水器の取り付け具などを足していくと、費用がかさんだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/','rakuten','383249_10000128:20221124:482b8f69:o20221116:s5'),
('citydog-simple-modern-cage','4か月のチワワ。プラスチック部品がひとつ割れたが、付属の予備で直せた。少し広めのすき間から脱走したので、すり抜け防止の対策も要ると感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/','rakuten','383249_10000128:20240308:9ec1b4ec:o20240305:s5')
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
('citydog-simple-modern-cage','小型犬の子犬が柵の広いところをすり抜け、別売りのシートを追加した。きれいな長方形にならず、タープがまっすぐ付かないので今はしまっている。マルチケースは重宝しているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/','rakuten','383249_10000128:20230126:41c0e918:o20230105:s4'),
('citydog-simple-modern-cage','初めて迎えた生後2か月の子犬がすり抜けたので、シートを張って様子を見ている。長方形に組めない、タープの横にすき間ができる、紙ホルダーで新しい紙が破れる、と気になる点を挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/383249_10000128/1.1/','rakuten','383249_10000128:20231111:482b8f69:o20231108:s4'),
('iris-system-circle-sts-1200t','屋根なしのマットホワイト。フレームが軽く組み立ても簡単で、イタグレが部屋でくつろいでいるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/','rakuten','201535_10029358:20260118:d8ce8901:o20260114:s5'),
('iris-system-circle-sts-1200t','これから迎える柴犬用。掃除しやすく広さも足りる。フローリングだと犬が走ったときにケージごと滑って動くので、底に滑り止めがあれば、と書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/','rakuten','201535_10029358:20181124:52e622df:o20181014:s4'),
('iris-system-circle-sts-1200t','2頭目となる3か月のビションフリーゼ用。トイレトレー2個と寝床を入れても余裕がある。屋根付きにしたので上に物を置けるのも便利だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/','rakuten','201535_10029358:20241211:adeaaa66:o20241207:s5'),
('iris-system-circle-sts-1200t','5kgを超えた6か月のミニチュアダックス（オス）。トイレと寝床を分けられる広さになった。ジョイントが固く、女性2人では組み立てられなかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/','rakuten','201535_10029358:20160131:896e6f1e:o20160127:s5'),
('iris-system-circle-sts-1200t','愛犬用に前の製品から買い替え。スライド式の扉で開け閉めが楽になった。奥行きは前より小さくなり、組み立てでは指が痛くなったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/','rakuten','201535_10029358:20170306:482b8f69:o20170214:s4'),
('iris-system-circle-sts-1200t','マルチーズ用。トイレとベッドを置いても余裕があり、組み立ても楽だった。使い始めたばかりなので星はひとつ控えたとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/','rakuten','201535_10029358:20230902:482b8f69:o20230901:s4'),
('iris-system-circle-sts-1200t','マルチーズのキャリーケース、トイレマット、ベッドを置いてちょうど良い大きさ。置き場所に合わせて、ドアの向きを変えて組み立てた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/','rakuten','201535_10029358:20141105:8a5b1cd9:o20141014:s5'),
('iris-system-circle-sts-1200t','生後3か月の子犬のトイレトレーニングに使用。扉の対角の奥にトイレを置くとシートを替えにくいので、横にも扉があればと感じている。もう一回り大きいサイズも欲しいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/','rakuten','201535_10029358:20241016:c4ed2083:o20241004:s4'),
('iris-system-circle-sts-1200t','新しく迎えた子犬のベッドとトイレがちょうど入る大きさ。扉側の柵が1本折れたが交換してもらえた。足元にガードがあればなお良いとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/','rakuten','201535_10029358:20160315:482b8f69:o20160213:s5'),
('iris-system-circle-sts-1200t','大きめに育ったチワワの成犬用。寒い地域なので床にジョイントマットを敷き、冬もご機嫌で過ごしているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/201535_10029358/1.1/','rakuten','201535_10029358:20241205:83b7b8e9:o20241105:s5'),
('iris-room-cage-rkg-700l','保護したペキニーズを迎え、前からいた犬たちのケージも傷んでいたので買いそろえた。値段やサイズ、キャスターには満足だが、ゆがみや傷が多かったので星4。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20170731:af489297:o20170727:s4'),
('iris-room-cage-rkg-700l','チワワの多頭飼いで、1頭が老犬になったのをきっかけに購入。トイレとベッドが収まるコンパクトさで、リビングに2つ並べても圧迫感が少ないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20160912:482b8f69:o20160901:s4'),
('iris-room-cage-rkg-700l','ミニチュアダックスのオスばかりの多頭飼い。短い留守番や食事に使い、落ち着いて食べられてけんか防止にもなった。キャスターのストッパーがなく、扉が引き戸でないのは残念とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20151116:9c799008:o20151113:s5'),
('iris-room-cage-rkg-700l','夜に体調を崩すことがあったミニチュアシュナウザー。様子が見えるようクレートから替えたら、体を伸ばして寝るようになった。マンションでも置ける小さめのサイズだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20170828:482b8f69:o20170803:s4'),
('iris-room-cage-rkg-700l','チワワ用。扉のロックと天板の開け閉めがスムーズで、キャスター付きなので掃除で動かすのも楽。ペットシーツ押さえがスチールなので、さびが心配だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20161018:3037ac48:o20161013:s4'),
('iris-room-cage-rkg-700l','ミニチュアダックスの外出時だけに使う。屋根付きで場所を取らず、組み立ても簡単だったので満足しているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20210806:5c121871:o20210805:s5'),
('iris-room-cage-rkg-700l','生後10か月のダックスが留守中にいたずらするので、留守番用に。歯が強い子だが丈夫で壊されなかった。帰宅すると少しずれていたが、本人はのんびり眠っていたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20190903:f6a5ff2a:o20190825:s5'),
('iris-room-cage-rkg-700l','ビションフリーゼの子犬にちょうど良い小ささで、軽くキャスターで動かしやすい。扉の網にすき間があるのは不備に感じ、その分を評価から引いたと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20181112:482b8f69:o20181109:s5'),
('iris-room-cage-rkg-700l','チワワの女の子用。トイレとベッドを小さく加工して中に収めた。明るい色でシンプル、組み立ても簡単だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20180701:ac516055:o20180624:s5'),
('iris-room-cage-rkg-700l','4kg近いミニピンに高さも幅もちょうど良く、中で落ち着いている様子だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20241016:482b8f69:o20241009:s5'),
('iris-room-cage-rkg-700l','3kgのタイニープードルにちょうど良い大きさ。キャスター付きで移動が楽なのが良いところ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20240817:482b8f69:o20240701:s4'),
('iris-room-cage-rkg-700l','扉が固定式ではなかったのが誤算だった。わんちゃんが大きくなったら別の商品を買うつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20240728:260ebd84:o20240725:s3'),
('iris-room-cage-rkg-700l','うちのチワワには少し小さめだったが、値段の割に良い品だという評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/259394_10039527/1.1/','rakuten','259394_10039527:20210420:482b8f69:o20210412:s5'),
('danimo-wood-cage-toilet-separate','マルプーの子犬に屋根なしのL。トイレと居場所が分かれていて、少し大きめでも初日からトイレの場所を覚えたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20261101:746e76f2:o20261025:s5'),
('danimo-wood-cage-toilet-separate','小型犬の子犬にはMで十分な広さ。ただジョイントが固くて男手が必要で、はまらない箇所や木枠の段差が残り、扉も固い。今は問題なく使っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20260911:cd9e4344:o20260811:s4'),
('danimo-wood-cage-toilet-separate','3か月のマルプーにMは少し広め。トイレが別室なのは良いが、作りに雑な所があり、中の仕切りをどこで留めるのか分かりにくかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20260920:0602386f:o20260915:s4'),
('danimo-wood-cage-toilet-separate','6か月のキャバリア用に屋根付きを。大きさとデザインは気に入ったが、組み立てに1時間以上かかった。このサイズに合うケージカバーがあればうれしいとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20260419:3b95fdd4:o20260411:s4'),
('danimo-wood-cage-toilet-separate','大きめのポメラニアン。ひとりで組めたが、ジョイントがはまりにくく手が痛くなった。重さがあってずれない一方、110cm幅では少し狭く、百円ショップのワイヤーネットで広げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20261025:3a8d3449:o20261022:s4'),
('danimo-wood-cage-toilet-separate','大きくなる見込みの小型犬種の子犬。教えなくても中のトイレで用を足せた。プラスチック部品が付けにくく、底板は子犬には滑りやすいので別の板に替えたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20261210:68ca846f:o20261117:s4'),
('danimo-wood-cage-toilet-separate','7kgのポメコギにちょうど良いサイズ。店頭より安く色も選べる。組み立ての説明に分かりにくい所があったが、値段を考えれば許せる範囲だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20260118:ef220bd2:o20260115:s4'),
('danimo-wood-cage-toilet-separate','チワックス用に屋根付きのM。トイレとの仕切り柵が固定できず、組み立てに時間がかかった。作りはしっかりしていて安く買えたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20261012:85ff8429:o20261008:s4'),
('danimo-wood-cage-toilet-separate','ポメラニアン用。トイレが別の部屋になっているので、しつけがしやすかった。娘と一緒に組み立て、分かりやすかったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20260926:bc6bf2ec:o20260925:s4'),
('danimo-wood-cage-toilet-separate','2か月の豆柴用。屋根なしが売り切れで屋根付きを買った。ひとりで簡単に組め、作りもしっかり。跳ぶ力が強いので、後から屋根を付けるつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20260902:482b8f69:o20260820:s5'),
('danimo-wood-cage-toilet-separate','3か月のコーギーのいたずら対策に屋根付きのLを選んだ（今は屋根を外している）。2人で30分かからずに組み立てられた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20260828:482b8f69:o20260824:s5'),
('danimo-wood-cage-toilet-separate','目の弱い子犬用。組み立ては簡単だったが、トイレトレーが扉に引っかかって引き出しにくいのが残念だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20260826:1e972d49:o20260808:s4'),
('danimo-wood-cage-toilet-separate','留守番の多いマルプーのため、広めのLを選んだ。組み立ては大変だったが、ナチュラルな色が部屋になじみ、トイレを分けられる点も良かったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/385432_10000900/1.1/','rakuten','385432_10000900:20260926:d81f9c70:o20260918:s5')
)
INSERT INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (
  SELECT 1 FROM review_sources x
  WHERE x.source_platform=s.source_platform AND x.source_review_id=s.source_review_id
);
