-- 3日ごと本記事（2026-12-04）：犬用ドライブボックス・ドライブシート（/dog-drive-box）
-- 変更理由：本記事「犬用ドライブボックス・ドライブベッドを公開口コミで比較」の商品9件と、楽天市場の公開購入者レビュー124件の要約を追加する（追加のみ）。
-- 出典：各商品の楽天市場レビュー一覧ページ1ページ目（https://review.rakuten.co.jp/item/1/<店舗ID_商品ID>/1.1/ など）。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）124行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない。
-- 想定追加件数：products 9 / reviews 124 / review_sources 124。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：要約候補147行すべてを別の取得で開き直し照合。一致124行のみ収録（星の数が食い違った2行、文末が途中で切れている可能性がある1行、本文に犬であることを示す語がなかった20行は除外）。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が出典ページで読めた本文から作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('radica-cordura-drive-bed-l', 'RADICA コーデュラ ドライブベッド L（〜15kg・飛び出し防止フック2本付）', 'dog-drive', 'https://www.amazon.co.jp/s?k=RADICA+%E3%83%A9%E3%83%87%E3%82%A3%E3%82%AB+%E3%82%B3%E3%83%BC%E3%83%87%E3%83%A5%E3%83%A9+%E3%83%89%E3%83%A9%E3%82%A4%E3%83%96%E3%83%99%E3%83%83%E3%83%89+%E7%8A%AC&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('parisdog-goodsleep-drive-bed-double', 'ParisDog PDグッドスリープドライブベッド・ダブル', 'dog-drive', 'https://www.amazon.co.jp/s?k=%E3%83%91%E3%83%AA%E3%82%B9%E3%83%89%E3%83%83%E3%82%B0+%E3%82%B0%E3%83%83%E3%83%89%E3%82%B9%E3%83%AA%E3%83%BC%E3%83%97+%E3%83%89%E3%83%A9%E3%82%A4%E3%83%96%E3%83%99%E3%83%83%E3%83%89&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('lealchum-drive-box-009m', 'Lealchum 犬 ドライブボックス（ドライブベッド）009M', 'dog-drive', 'https://www.amazon.co.jp/s?k=Lealchum+%E7%8A%AC+%E3%83%89%E3%83%A9%E3%82%A4%E3%83%96%E3%83%9C%E3%83%83%E3%82%AF%E3%82%B9&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('smileprice-drive-box-sml', 'スマイルプライス 犬 ドライブボックス S／M／L（外が見える・折りたたみ）', 'dog-drive', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E3%83%89%E3%83%A9%E3%82%A4%E3%83%96%E3%83%9C%E3%83%83%E3%82%AF%E3%82%B9+%E6%8A%98%E3%82%8A%E3%81%9F%E3%81%9F%E3%81%BF+%E5%A4%96%E3%81%8C%E8%A6%8B%E3%81%88%E3%82%8B+S+M+L&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('iris-drive-box-pdfw30', 'アイリスオーヤマ 犬用ドライブボックス PDFW-30（Sサイズ・5kg以下）', 'dog-drive', 'https://www.amazon.co.jp/s?k=%E3%82%A2%E3%82%A4%E3%83%AA%E3%82%B9%E3%82%AA%E3%83%BC%E3%83%A4%E3%83%9E+%E3%83%89%E3%83%A9%E3%82%A4%E3%83%96%E3%83%9C%E3%83%83%E3%82%AF%E3%82%B9+PDFW-30&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('lucien-sayo-drive-box', 'ルシアン・エ・サヨ ドライブボックス（S〜5kg／M〜10kg）', 'dog-drive', 'https://www.amazon.co.jp/s?k=%E3%83%AB%E3%82%B7%E3%82%A2%E3%83%B3%E3%83%BB%E3%82%A8%E3%83%BB%E3%82%B5%E3%83%A8+%E3%83%89%E3%83%A9%E3%82%A4%E3%83%96%E3%83%9C%E3%83%83%E3%82%AF%E3%82%B9&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('next-online-drive-seat-hammock', 'Nextオンライン 後部座席用ドライブシート（ハンモック型・底板入り）', 'dog-drive', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E3%83%89%E3%83%A9%E3%82%A4%E3%83%96%E3%82%B7%E3%83%BC%E3%83%88+%E5%BE%8C%E9%83%A8%E5%BA%A7%E5%B8%AD+%E5%BA%95%E6%9D%BF%E5%85%A5%E3%82%8A+%E3%83%8F%E3%83%B3%E3%83%A2%E3%83%83%E3%82%AF&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('plusnao-dog-seatbelt', 'Plus Nao 犬用シートベルト（車専用リード）', 'dog-drive', 'https://www.amazon.co.jp/s?k=%E7%8A%AC%E7%94%A8+%E3%82%B7%E3%83%BC%E3%83%88%E3%83%99%E3%83%AB%E3%83%88+%E8%BB%8A%E5%B0%82%E7%94%A8%E3%83%AA%E3%83%BC%E3%83%89&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('civillife-dog-seatbelt', 'Civil Life 犬用シートベルト（伸縮・長さ調整）', 'dog-drive', 'https://www.amazon.co.jp/s?k=Civil+Life+%E7%8A%AC+%E3%82%B7%E3%83%BC%E3%83%88%E3%83%99%E3%83%AB%E3%83%88+%E4%BC%B8%E7%B8%AE&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('radica-cordura-drive-bed-l','キャバリア',NULL,NULL,'multi repeat','7kg台と6kg台のキャバリア2頭に1つずつ用意した、3回目の購入。前に使っていたものも長持ちしたので耐久性には満足している。新品はふかふかで、届いた実物の色は写真より明るめだった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l',NULL,NULL,NULL,'size','10kgの犬だと、丸くなれば収まるが体を伸ばして寝るには少し窮屈。車での移動は快適で安心になったと評価する一方、生地に熱がこもるのか、乗ったあとに息がハアハアと荒くなることがあると書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','柴犬',NULL,NULL,'size','8kgの柴犬にLサイズがちょうど合った。思っていたより軽くて扱いやすく、中綿がしっかり詰まって張りがある。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','パグ',NULL,NULL,NULL,'車に乗ると中を歩き回っていた10kgのパグが、このベッドに入るとうとうとするようになった。汚れが付きにくそうな素材も気に入っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','シュナウザー',NULL,NULL,NULL,'8kgのシュナウザー用。付属のベルト2本と車のシートベルトの両方で固定できるので安心感がある。柄も可愛らしいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','マルチーズ、カニンヘンダックス','small',NULL,'multi','2.2kgのマルチーズと3.4kgのカニンヘンダックスを一緒に乗せている。3か所で固定でき、以前の箱型より安定した。並んで寝ればちょうどよい広さだが、2頭が重なったりじゃれ合ったりするので、耐久性がもつかを気にしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','ポメラニアン',NULL,NULL,NULL,'3kgのポメラニアンの男の子。前に試したドライブ用品は気に入らずに暴れていたが、これには届いてすぐあごを乗せて眠った。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','柴犬',NULL,NULL,'senior','高齢になった10kgの柴犬。以前のカゴから乗り換え、ベルトで座席に固定できるので安全面でも安心できると評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','MIX',NULL,NULL,NULL,'11kgのミックス犬に使用。生地がしっかりしていて大きさも合い、取り付けにも手間取らなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','ミニチュアダックスフンド',NULL,NULL,NULL,'6.6kgのミニチュアダックス。車に残して買い物に行くと吠えて落ち着かなかったのが、このベッドに頭を乗せて静かに待てるようになったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l',NULL,'medium',NULL,'size','8kgの中型犬がすっぽり収まり、色合いも好み。ハーネスにつなぐベルトも長さを調整できればよかった、という点を不満に挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','トイプードル',NULL,NULL,'multi','2.5kgと2.7kgのトイプードル2頭。怖がるかと思ったが、最初から並んで落ち着いて座っていた。ときどき前足で掘る仕草をしても、生地に傷みは出ていない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l',NULL,NULL,NULL,'senior repeat','10歳のシニア犬用に2個目を購入し、前回のファブリック素材からコーデュラ素材に変えた。届いた途端に自分から入って眠り、虫が付きにくそうな点も良いとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','コーギー',NULL,NULL,'size','9.8kgのコーギー。表地も中綿もしっかりしていて色も気に入ったが、もうひと回り大きいサイズがあればうれしかったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','ゴールデンドゥードル',NULL,NULL,'size','9.5kgのゴールデンドゥードル。以前のドライブボックスは手足の長い体には狭そうだった。毛が付きにくく丈夫な素材とクッションの良さを挙げ、すっぽり入ってくつろいでいると報告している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l',NULL,NULL,NULL,'repeat','同じ商品の色違いに買い替えた。長く使ってもクッションがへたらず型崩れしなかった一方、開封時の独特のにおいがなかなか抜けず、星を1つ減らしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','トイプードル',NULL,NULL,NULL,'6.6kgのトイプードル。ボリュームがあってしっかりした作りで、ふかふかの縁にもたれてくつろいでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','シーポメ',NULL,NULL,NULL,'6.2kgのシーポメ。作りもサイズも良さそうだが、生地のシャカシャカした手ざわりが気になるのか、まだ自分からは入ってくれない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','トイプードル',NULL,NULL,'puppy','2.5kgのトイプードルの子犬。クレートで移動すると車酔いで吐いていたが、このベッドに乗せるようになってからは吐かなくなった。撥水なのも便利だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l','トイプードル',NULL,NULL,'size','7kgのトイプードル。初日は入らなかったが、翌日に使い古しのクッションを中に入れたら入ってあごを乗せた。少し狭めに見えるものの、車内ではこのくらいの方が安全だと考えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('radica-cordura-drive-bed-l',NULL,NULL,NULL,NULL,'ふかふかで生地がしっかりしていて、見た目も好み。以前使った別の製品は底のクッションがすぐよれたが、これは形を保っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/'),
('parisdog-goodsleep-drive-bed-double','ビションフリーゼ',NULL,NULL,NULL,'ビションフリーゼ用。デザインが可愛く、側面までクッションが入っているので安全そうだと感じている。少し大きく思えたが、使ううえで問題はないとしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double','チワックス',NULL,NULL,'multi','5kgと3kgのチワックス2頭で使っても余裕がある。厚みがあってふかふかで、撥水生地なので汚れを拭き取りやすい。寒い日は生地が冷たくなるため、冬はブランケットを敷くつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double',NULL,NULL,NULL,'puppy','10kg弱の保護犬の子犬。初めは不安そうだったが、ふかふかの中で安心して眠るようになり、車でのお出かけの練習を始めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double','コーギー',NULL,NULL,NULL,'14kgのコーギーでも大きさは問題なく使えた。価格に見合う品質だと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double','チワックス',NULL,NULL,'multi','約4.5kgのチワックス2匹用。弾力があってブレーキのときの衝撃もやわらげてくれそうだが、2匹で入ると少し窮屈に感じるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double','マルプー',NULL,NULL,NULL,'4.1kgのマルプーにちょうどよい大きさで、色も可愛い。ドライブ中もゆったり過ごせそうだと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double','マルチーズ',NULL,NULL,NULL,'5kgのマルチーズ。しっかりした作りで、運転していても安心感がある。ただ重さがあるので、キャリーバッグとして持ち歩くのは難しいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double',NULL,NULL,NULL,NULL,'9kgの犬。袋から出した途端に自分から入り、車でも自分から助手席に乗ったので、気に入ったようだと安心している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double','マルチーズ',NULL,NULL,'multi','3kgのマルチーズ2頭が入っても余裕がある。ふかふかで見た目もおしゃれ、縫製もしっかりしていると評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double','トイプードル',NULL,NULL,NULL,'4kgのトイプードル。防水カバーなので、吐いたり水をこぼしたりしても困らない。クッションがやわらかく車の振動も気にならないといい、カバーだけの単品販売を望んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double','ヨークシャーテリア','small',NULL,NULL,'3.5kgのヨーキー。厚いクッションが体を支え、小型犬でも縁越しに外の景色を楽しめるようだ。座席への取り付けと取り外しも簡単だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double','フレンチブルドッグ',NULL,NULL,NULL,'フレブル用。想像以上にふかふかで、生地は丈夫で水を弾く。愛犬の体調が急に崩れた日の帰り道、ベッドに収まって静かに休んでいたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('parisdog-goodsleep-drive-bed-double','ダックスフンド',NULL,NULL,NULL,'10kgのダックスフンドでLを使用。側面の立ち上がりがしっかりした物を探していて、クッションの厚さにも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/'),
('lealchum-drive-box-009m',NULL,NULL,NULL,'scared','怖がりの愛犬用。丈夫そうな作りが決め手になった。想像より大きかったものの、嫌がらずに入ってくれた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/'),
('lealchum-drive-box-009m','チワックス',NULL,NULL,NULL,'7kgのチワックス。圧縮されて届いたが形はすぐ戻り、開けてすぐ中でゆったりしていた。クッションと敷きシーツの間にすき間がある点は気になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/'),
('lealchum-drive-box-009m','チワワ',NULL,NULL,NULL,'2kgのチワワ。クレートに入れると鳴いていたのが、このベッドでは落ち着いて過ごしている。大きさも合っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/'),
('lealchum-drive-box-009m','コーギー',NULL,NULL,NULL,'コーギー用。開封後すぐにふくらみ、体がちょうど収まって、あご乗せの高さも合う。まだ車で使っていないので星は4にしたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/'),
('lealchum-drive-box-009m','パピヨン',NULL,NULL,'size','思ったより大きかったが、3kgのパピヨンにはゆとりがあって十分だという。届くのも早かった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/'),
('lealchum-drive-box-009m','トイプードル',NULL,NULL,NULL,'3.5kgのトイプードル。縁を押してもへたらない作りで、中でくつろいで寝られる広さがある。家の中に置いても使えそうだと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/'),
('lealchum-drive-box-009m','ミニチュアシュナウザー',NULL,NULL,NULL,'7.7kgのミニチュアシュナウザー。展示会で実物を見てから購入した。ゆったりできる広さで作りもよく、本人も気に入った様子。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/'),
('lealchum-drive-box-009m','トイプードル',NULL,NULL,'travel','トイプードル用。配送のトラブルはあったが旅行の出発には間に合った。広さに余裕があり、ドライブ中もゆったり座ってリラックスしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/'),
('lealchum-drive-box-009m','柴犬',NULL,NULL,NULL,'展示会で実物を確かめてから購入。柴犬でも十分な大きさで、作りがしっかりしていて乗り心地も良さそうだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/'),
('lealchum-drive-box-009m','フレンチブルドッグ',NULL,NULL,NULL,'10kgのフレブルにサイズがぴったりで、デザインも気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/'),
('lealchum-drive-box-009m',NULL,NULL,NULL,NULL,'部屋に置いたときは入らなかったのに、車に設置したらすんなり入った。作りがしっかりしていて、愛犬も心地よさそうにしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/'),
('smileprice-drive-box-sml','ヨークシャーテリア',NULL,NULL,'size','4.2kgのヨーキーにMサイズでちょうどよく、軽自動車の助手席にもぎりぎり置けた。届いた直後はにおいが強かったが、数日風に当てると和らいだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('smileprice-drive-box-sml',NULL,'small',NULL,'size','小型犬だがLを選んで正解だった。届いてすぐ入って寝た。ビニールのにおいはあるものの気にならない範囲で、コンパクトに畳めるのも便利だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('smileprice-drive-box-sml','トイプードル',NULL,NULL,'multi','6kgと3kgのトイプードル2匹を入れても余裕がある。ひもで座席に固定できるので、移動中も安心していられる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('smileprice-drive-box-sml',NULL,NULL,NULL,NULL,'前に使っていたボックスは型崩れしたが、Lは高さがあるので愛犬が縁に登らず中でくつろいでいる。ただ、登られたら形が崩れそうだとも感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('smileprice-drive-box-sml','フレンチブルドッグ',NULL,NULL,'multi','フレブルを4頭飼っていて、後部座席で若い2頭を入れている。トイレシートを固定できるので足が汚れていても乗せやすく、天井のふたを開け閉めできるのも便利。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/')
)
INSERT INTO reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.product_id,n.dog_breed,n.dog_size,n.coat_type,n.needs,n.summary,n.source_type,n.source_url
FROM new_reviews n
WHERE NOT EXISTS (
  SELECT 1 FROM reviews r
  WHERE r.product_id=n.product_id
    AND r.summary=n.summary
);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('smileprice-drive-box-sml','ジャックラッセルテリア',NULL,NULL,NULL,'11か月・6.3kgのジャックラッセルテリアの通院に使用。エリザベスカラーを着けた状態でも足を伸ばして休め、底にペットシーツを敷けるのも安心材料だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('smileprice-drive-box-sml','柴犬',NULL,NULL,'size','成長すると10kgを超えそうだと獣医に言われた柴犬のため、Lを選んだ。折りたたみ式で組み立てが簡単で、犬は中で遊んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('smileprice-drive-box-sml',NULL,NULL,NULL,NULL,'車内で足をかけて外をのぞきたがる犬なので、フレーム入りの箱型を選んだ。フレームはもう少ししっかりしている方がよかったと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('smileprice-drive-box-sml',NULL,NULL,NULL,'senior','老犬を乗せるのに使用。側面のファスナーから抱いて出し入れでき、メッシュが日よけにもなる。畳むと薄くなる一方、シートの形によっては固定に工夫が要った。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('smileprice-drive-box-sml',NULL,'small',NULL,'senior size','年を取ってきた小型犬をゆったり寝かせたくて大きめを選び、ちょうどよかった。柄も気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('smileprice-drive-box-sml','フレンチブルドッグ',NULL,NULL,'multi repeat','フレブル2頭が寝られる広さ。犬が縁に脚をかけて窓の外を見るため、何年か使うと角が破れて骨組みが出てくるそうで、そのたびに買い替えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('smileprice-drive-box-sml','柴犬',NULL,NULL,'size','10kg弱の柴犬。狭いとかわいそうだとLにしたが、大きすぎたかもしれない。内側の手ざわりは良いが、においが強いので外で干してから使うつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('smileprice-drive-box-sml','ブルドッグ',NULL,NULL,'repeat','ブルドッグ用で、これが3代目。強度があって重宝しているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/'),
('iris-drive-box-pdfw30',NULL,NULL,NULL,'puppy','子犬用。メッシュ越しに運転中も様子が見え、ふたがしっかり閉まるので飛び出すことはなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','カニンヘンダックスフンド',NULL,NULL,'puppy','生後3か月半・2.5kgのカニンヘンダックス。軽自動車の助手席にぴったりで、寝そべってもまだ余裕があり、おとなしく乗ってくれる。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','チワワ',NULL,NULL,NULL,'3.5kgのチワワ。作りはしっかりしているが、飛び出し防止のリード2本が暴れたときに絡まり、首が締まりかけた。リードは1本で使うよう勧めている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','トイプードル',NULL,NULL,'size','もうすぐ2歳のトイプードル。おとなしく座ってくれるが、Sサイズは体格によってはきつく、Mにすればよかったかもしれないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','チワワ',NULL,NULL,'puppy','生後6か月・1.6kgのチワワ。クレートでは車酔いしていたが、これに替えてからは酔わず、走行中の安定感もある。座席への取り付けは少し手間だという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','ヨークシャーテリア',NULL,NULL,NULL,'ヨークシャーテリア用。実物の大きさが理想的で、手持ちのベッドのクッションも中に収まった。入口の壁はやや高めだが、一面だけ開けられるのが便利。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','マルーキー',NULL,NULL,NULL,'3.5kgのマルーキー。ドライブ用だが、いざというときはキャリーにもなる。ファスナー式の組み立てはやや大変。素材が硬めなので、噛む子でも壊しにくそうだという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','チワワ',NULL,NULL,'puppy','生後7か月・2.2kgのチワワ。車酔いしやすいが、これに入れると酔わずにおとなしく過ごした。内側が明るく様子が見やすい点は、以前のプラスチック製クレートより良いとしている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','チワワ',NULL,NULL,NULL,'3.2kgのチワワでSサイズでも余裕があり、助手席にすっぽり収まった。外の景色も見られる。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','チワワ',NULL,NULL,NULL,'1.6kgのチワワにはやや広めだが、運転中も箱の中で座っていて安心できる。組み立てのときのファスナーが上がりにくいのが不満。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','チワワ',NULL,NULL,NULL,'チワワ用。高さがもう少しあればよかったという。2本の飛び出し防止リードが脚に絡まり、犬がかじってしまった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','チワワ',NULL,NULL,'puppy','生後4か月のチワワ。作りはしっかりしているが、何でも噛む時期でふちをかじるため、マットで隠している。キャリーでは吐いたことがあるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','チワワ',NULL,NULL,'scared','商品自体に問題はなく安く買えたが、チワワが嫌がってなかなか慣れてくれない。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','チワワ',NULL,NULL,'size','2.4kgのチワワ。丸くなれば収まるが、手足を伸ばして寝るには少し狭い。座っているときは小さめの方が体が振られにくいとも感じており、前のポケットにマチがあれば便利だと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30','ポメラニアン',NULL,NULL,NULL,'3kgのポメラニアンにちょうどよい大きさ。シートベルトを通して固定できる。レストランの椅子の上に置いてもおとなしくしていた。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('iris-drive-box-pdfw30',NULL,NULL,NULL,'puppy','ブリーダーから子犬を迎える日に使い、怖がらず車酔いもしなかった。上がメッシュで開け閉めしやすい。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/'),
('lucien-sayo-drive-box','ダックスフンド',NULL,NULL,'multi','ダックス2頭で使っても窮屈さはない。ただ犬が前足をかけると前面がへこむこと、本体が重いこと、価格が高いことは不満として挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box',NULL,NULL,NULL,NULL,'助手席でワンコが落ち着いて乗ってくれる。底がやや硬いのでクッションを敷いて使用。側面がへこみやすいのが気になる点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','フレンチブルドッグ',NULL,NULL,NULL,'フレブル用。デザインと作りに満足しているが、届いたときの独特なにおいが少し気になった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','ミニチュアダックスフンド',NULL,NULL,NULL,'ミニチュアダックス1匹。乗せている間も犬を気にせず運転できるようになり、見た目にも機能にも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','デカチュアダックス',NULL,NULL,'multi','大きめのミニチュアダックス2頭が入ってもまだ余裕がある。出入りは上のふたからだけで、前からは出し入れできない。値は張るが作りに見合うという評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','ポメラニアン',NULL,NULL,'size','生後9か月・3kgのポメラニアン。脚が長いのでMにして、伏せた姿勢にちょうど合った。軽自動車の助手席だと入りきらないかもしれないと注意している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','ミニチュアダックスフンド',NULL,NULL,NULL,'2.5kgのミニチュアダックスの男の子。中で落ち着いてくれるので安心して運転できる。上ぶたの革ベルトが短く、ふたのファスナーを閉めるのに手間取る点は不満。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','チワワ',NULL,NULL,NULL,'2.1kgのチワワ用で、助手席に合うサイズ。組み立てはやや面倒。5.7kgのプードルと2匹一緒に入れるのは無理だったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','ミニチュアダックスフンド',NULL,NULL,NULL,'4.5kgのミニチュアダックスにMサイズ。大きさに余裕があり、デザインも良い。価格は高いが納得しているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','トイプードル',NULL,NULL,NULL,'4.1kgのトイプードル。上ぶたが付いていて見た目も可愛く、作りもしっかり。値段は高めと書き添えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','マルプー',NULL,NULL,'multi','4kgのマルプー用にMを買い、その後迎えた1kgほどの2匹目と一緒に乗せても余裕がある。見た目も気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box',NULL,NULL,NULL,'puppy','子犬を迎えてから車で使用。座面の下にあるリード用の金具が、横になったときに当たって痛そうなので、ペットシーツを敷いて対策している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','チワワ',NULL,NULL,'multi','チワワ2匹。自分から入ってすぐに慣れた。デザインにも作りにも満足しているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','プードル',NULL,NULL,NULL,'プードル1匹で使用。側面に前足やあごをかけるとしなるので、かっちりした箱を求める人には向かないとしている。それでもドライブは楽しく過ごせた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('lucien-sayo-drive-box','トイプードル',NULL,NULL,'puppy multi','トイプードルの子犬2匹に十分な広さで、見た目も可愛い。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/'),
('next-online-drive-seat-hammock','チワワ',NULL,NULL,'multi travel','4.0kgと4.6kgのチワワ2頭を乗せ、夏の長距離移動で使用。底板が硬く犬が足元へ落ちにくいうえ、エアコンの風も後ろまで届き、長時間でも体調を崩さず眠れていたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock','ラブラドールレトリバー',NULL,NULL,'size','ラブラドールを乗せるためスペーシアギアの後部座席に設置し、下にコンパネを敷いている。この車の後部座席にはサイズがきつめだったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock','ハスキー、ラブミックス',NULL,NULL,'multi','ハスキーとラブラドールミックスの2頭用。底板がしっかりしていて、ファスナーも動かしやすい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock','ペキニーズ',NULL,NULL,'size','ペキニーズ用にヤリスクロスで使用。高さと横幅が足りず、上の方がたるんでしまった。届くのは早かった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock',NULL,NULL,NULL,NULL,'作りがしっかりしていて、においもほとんど気にならない。両端に人が座れるよう中板と生地を切って加工したので見た目は悪いが、愛犬は落ち着いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock',NULL,NULL,NULL,NULL,'13kgの犬が乗っても頑丈で、汚れが付きにくく、くつろげる広さもあるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock',NULL,NULL,NULL,NULL,'以前は後部座席にひざ掛けを敷いて代用していた。これに替えて、愛犬と安心してドライブに出かけられるようになったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock',NULL,NULL,NULL,'puppy','子犬を乗せてルーミーで使用。カーブや坂道でもよろけず、かじられても今のところ傷は付いていない。たるむ箇所があることと、素材のにおいが強めな点で星を1つ減らした。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock','ラブラドールレトリバー',NULL,NULL,NULL,'ラブラドール用。車内と愛犬の毛色に合わせて黒を選び、安定感と素材の質にも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock',NULL,NULL,NULL,NULL,'FREEDの後部座席で使用。中板がしっかりしていて振動がやわらぎ、愛犬が足元に落ちる心配もなくなった。雨の日に設置したときも生地が水をはじいた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock',NULL,'large',NULL,NULL,'大型犬用。サイズはほぼぴったりで全体には満足しているが、大型犬には底板がもう少し厚いとありがたいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/')
)
INSERT INTO reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.product_id,n.dog_breed,n.dog_size,n.coat_type,n.needs,n.summary,n.source_type,n.source_url
FROM new_reviews n
WHERE NOT EXISTS (
  SELECT 1 FROM reviews r
  WHERE r.product_id=n.product_id
    AND r.summary=n.summary
);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('next-online-drive-seat-hammock',NULL,'large',NULL,NULL,'24kgの大型犬を乗せて大型SUVに設置。座面の板がしっかりしていて、前面メッシュのファスナーも開け閉めしやすい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock',NULL,'large',NULL,'multi shedding','大型犬2匹を乗せても余裕があり、抜け毛の片付けが楽になった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock',NULL,NULL,NULL,NULL,'フリードの後部座席にぴったりで、アシストグリップがなくても取り付けられた。底が硬いので犬も動きやすそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock',NULL,NULL,NULL,'shedding','マツダCX-5にぴったり合い、作りも想像以上にしっかりしている。愛犬を乗せたあとの抜け毛の掃除に悩まなくなった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('next-online-drive-seat-hammock',NULL,NULL,NULL,NULL,'大きくなってクレートに入らなくなった飼い犬のために購入。周りを見渡しながらゆったり寝られるようになった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/'),
('plusnao-dog-seatbelt','ポメラニアン',NULL,NULL,'repeat','4.8kgのおとなしいポメラニアン。座席に慣れてきたので、初めてシートベルトでつないでみた。これが2本目。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/'),
('plusnao-dog-seatbelt','ポメラニアン',NULL,NULL,NULL,'車好きのポメラニアン。以前はケースに入れて乗せていたが、助手席がお気に入りになったので購入した。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/'),
('plusnao-dog-seatbelt','ゴールデンレトリバー',NULL,NULL,'puppy','生後8か月のゴールデンレトリバー。力が強く落ち着きがないので心配したが、問題なく使えた。値段も手頃だった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/'),
('plusnao-dog-seatbelt','柴犬',NULL,NULL,'puppy','生後5か月・5kgの柴犬。以前は車の枕にリードを巻き付けていたが、これは軽自動車の後部座席のシートベルト差し込み口にカチッとはまり、長さも調整できて便利。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/'),
('plusnao-dog-seatbelt','柴犬',NULL,NULL,NULL,'車での外出が増えて探していた。安く手に入り、柴犬もきちんとつないでおける。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/'),
('plusnao-dog-seatbelt',NULL,NULL,NULL,NULL,'美容院への移動で使用。最初は暴れたものの、すぐ落ち着いておとなしくなった。ひもはしっかりしているという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/'),
('plusnao-dog-seatbelt',NULL,'small',NULL,NULL,'小型犬を助手席に乗せたら、いちばん短くしても長すぎて運転中に膝へ乗ってきてしまい危なかった。後部座席なら、クレートより自由に動けて犬も楽そうだという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/'),
('plusnao-dog-seatbelt',NULL,NULL,NULL,NULL,'後部座席をワンコ専用にしており、座席の間から顔を出して運転を邪魔されることがなくなった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/'),
('plusnao-dog-seatbelt',NULL,NULL,NULL,NULL,'レガシィとパジェロミニの両方で問題なく使えた。安価で、ワンコの安全や道路交通法の面でも役立ちそうだとしている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/'),
('civillife-dog-seatbelt',NULL,'small',NULL,NULL,'後部座席が定位置の小型犬。シートベルトの差し込み口に問題なくはまり、リードをヘッドレストに掛けていた頃より安全になったと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/'),
('civillife-dog-seatbelt',NULL,'large',NULL,NULL,'大型犬に使っても丈夫で、安心して任せられるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/'),
('civillife-dog-seatbelt',NULL,NULL,NULL,NULL,'リードを手で持たずに済み、飛び出しの心配が減った。長さの調整が簡単で、伸縮するぶん愛犬の体への負担も少なそうに見える。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/'),
('civillife-dog-seatbelt',NULL,NULL,NULL,NULL,'同乗中の愛犬を固定できるので安心して運転できる。初めは動き回っていたが、そのうち助手席に座っているようになった。頑丈さにも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/'),
('civillife-dog-seatbelt','トイプードル',NULL,NULL,'multi','1.5kgと8kgのトイプードル2頭用に2本購入。小さくて持ち運びやすく、ひもは頑丈でバックルの抜き差しもスムーズ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/'),
('civillife-dog-seatbelt',NULL,'medium',NULL,NULL,'約17kgの中型犬（メス）。長めなので助手席でもゆったりでき、長さも調整できる。古い型のエクストレイルのシートベルトにも問題なく差し込めた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/'),
('civillife-dog-seatbelt',NULL,'medium',NULL,'puppy','生後5か月の大きめの中型犬。クレートでは暴れて危ないので、後部座席にマットを敷いてこれでつないだところ、飛び出しを防げて運転に集中できた。クレートを隣に固定するにはもう少し長さが欲しく、首輪よりハーネスにつなぐ方が快適かもしれないとも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/'),
('civillife-dog-seatbelt',NULL,'small',NULL,NULL,'小型犬を助手席に乗せている。いちばん短くしてもやや長いが、おとなしく座っているので困ってはいない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/'),
('civillife-dog-seatbelt',NULL,NULL,NULL,NULL,'犬の飛び出しを防ぐ目的で購入し、安心して乗せられるようになったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/'),
('civillife-dog-seatbelt',NULL,NULL,NULL,NULL,'ベルトの差し込み口にはしっかりはまる。伸縮はするものの、もう少し長くできればさらに良かったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/')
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
('radica-cordura-drive-bed-l','7kg台と6kg台のキャバリア2頭に1つずつ用意した、3回目の購入。前に使っていたものも長持ちしたので耐久性には満足している。新品はふかふかで、届いた実物の色は写真より明るめだった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260902:482b8f69:o20260810:s5'),
('radica-cordura-drive-bed-l','10kgの犬だと、丸くなれば収まるが体を伸ばして寝るには少し窮屈。車での移動は快適で安心になったと評価する一方、生地に熱がこもるのか、乗ったあとに息がハアハアと荒くなることがあると書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260613:fc57ff53:o20260410:s5'),
('radica-cordura-drive-bed-l','8kgの柴犬にLサイズがちょうど合った。思っていたより軽くて扱いやすく、中綿がしっかり詰まって張りがある。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260404:299d9988:o20260402:s4'),
('radica-cordura-drive-bed-l','車に乗ると中を歩き回っていた10kgのパグが、このベッドに入るとうとうとするようになった。汚れが付きにくそうな素材も気に入っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260730:bf0b5dfb:o20260714:s5'),
('radica-cordura-drive-bed-l','8kgのシュナウザー用。付属のベルト2本と車のシートベルトの両方で固定できるので安心感がある。柄も可愛らしいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20261025:7be449cc:o20261020:s5'),
('radica-cordura-drive-bed-l','2.2kgのマルチーズと3.4kgのカニンヘンダックスを一緒に乗せている。3か所で固定でき、以前の箱型より安定した。並んで寝ればちょうどよい広さだが、2頭が重なったりじゃれ合ったりするので、耐久性がもつかを気にしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20251216:482b8f69:o20251210:s5'),
('radica-cordura-drive-bed-l','3kgのポメラニアンの男の子。前に試したドライブ用品は気に入らずに暴れていたが、これには届いてすぐあごを乗せて眠った。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260922:482b8f69:o20260907:s5'),
('radica-cordura-drive-bed-l','高齢になった10kgの柴犬。以前のカゴから乗り換え、ベルトで座席に固定できるので安全面でも安心できると評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260504:08bf262f:o20260424:s5'),
('radica-cordura-drive-bed-l','11kgのミックス犬に使用。生地がしっかりしていて大きさも合い、取り付けにも手間取らなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20261112:482b8f69:o20261102:s5'),
('radica-cordura-drive-bed-l','6.6kgのミニチュアダックス。車に残して買い物に行くと吠えて落ち着かなかったのが、このベッドに頭を乗せて静かに待てるようになったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20261027:5387a0db:o20261025:s5'),
('radica-cordura-drive-bed-l','8kgの中型犬がすっぽり収まり、色合いも好み。ハーネスにつなぐベルトも長さを調整できればよかった、という点を不満に挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260701:020e6209:o20260605:s4'),
('radica-cordura-drive-bed-l','2.5kgと2.7kgのトイプードル2頭。怖がるかと思ったが、最初から並んで落ち着いて座っていた。ときどき前足で掘る仕草をしても、生地に傷みは出ていない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260409:4df5bc44:o20260402:s5'),
('radica-cordura-drive-bed-l','10歳のシニア犬用に2個目を購入し、前回のファブリック素材からコーデュラ素材に変えた。届いた途端に自分から入って眠り、虫が付きにくそうな点も良いとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20261024:841c4039:o20261022:s5'),
('radica-cordura-drive-bed-l','9.8kgのコーギー。表地も中綿もしっかりしていて色も気に入ったが、もうひと回り大きいサイズがあればうれしかったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20261022:1311d34f:o20261015:s4'),
('radica-cordura-drive-bed-l','9.5kgのゴールデンドゥードル。以前のドライブボックスは手足の長い体には狭そうだった。毛が付きにくく丈夫な素材とクッションの良さを挙げ、すっぽり入ってくつろいでいると報告している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20261122:b54575f3:o20261119:s5'),
('radica-cordura-drive-bed-l','同じ商品の色違いに買い替えた。長く使ってもクッションがへたらず型崩れしなかった一方、開封時の独特のにおいがなかなか抜けず、星を1つ減らしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260901:482b8f69:o20260830:s4'),
('radica-cordura-drive-bed-l','6.6kgのトイプードル。ボリュームがあってしっかりした作りで、ふかふかの縁にもたれてくつろいでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260730:482b8f69:o20260706:s5'),
('radica-cordura-drive-bed-l','6.2kgのシーポメ。作りもサイズも良さそうだが、生地のシャカシャカした手ざわりが気になるのか、まだ自分からは入ってくれない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260729:ae0060a0:o20260717:s4'),
('radica-cordura-drive-bed-l','2.5kgのトイプードルの子犬。クレートで移動すると車酔いで吐いていたが、このベッドに乗せるようになってからは吐かなくなった。撥水なのも便利だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260729:7ec47e5b:o20260707:s5'),
('radica-cordura-drive-bed-l','7kgのトイプードル。初日は入らなかったが、翌日に使い古しのクッションを中に入れたら入ってあごを乗せた。少し狭めに見えるものの、車内ではこのくらいの方が安全だと考えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20260620:bb784a9a:o20260512:s5'),
('radica-cordura-drive-bed-l','ふかふかで生地がしっかりしていて、見た目も好み。以前使った別の製品は底のクッションがすぐよれたが、これは形を保っているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255378_10021712/1.1/','rakuten','255378_10021712:20261023:a99e918b:o20261017:s5'),
('parisdog-goodsleep-drive-bed-double','ビションフリーゼ用。デザインが可愛く、側面までクッションが入っているので安全そうだと感じている。少し大きく思えたが、使ううえで問題はないとしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20261102:fb9fc675:o20261031:s5'),
('parisdog-goodsleep-drive-bed-double','5kgと3kgのチワックス2頭で使っても余裕がある。厚みがあってふかふかで、撥水生地なので汚れを拭き取りやすい。寒い日は生地が冷たくなるため、冬はブランケットを敷くつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20251225:915dee1d:o20251205:s4'),
('parisdog-goodsleep-drive-bed-double','10kg弱の保護犬の子犬。初めは不安そうだったが、ふかふかの中で安心して眠るようになり、車でのお出かけの練習を始めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20260720:da66cf3d:o20260717:s5'),
('parisdog-goodsleep-drive-bed-double','14kgのコーギーでも大きさは問題なく使えた。価格に見合う品質だと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20261024:2c97c22a:o20261014:s5'),
('parisdog-goodsleep-drive-bed-double','約4.5kgのチワックス2匹用。弾力があってブレーキのときの衝撃もやわらげてくれそうだが、2匹で入ると少し窮屈に感じるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20261020:482b8f69:o20261015:s4'),
('parisdog-goodsleep-drive-bed-double','4.1kgのマルプーにちょうどよい大きさで、色も可愛い。ドライブ中もゆったり過ごせそうだと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20260209:482b8f69:o20260205:s5'),
('parisdog-goodsleep-drive-bed-double','5kgのマルチーズ。しっかりした作りで、運転していても安心感がある。ただ重さがあるので、キャリーバッグとして持ち歩くのは難しいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20250710:b0fe6976:o20250615:s5'),
('parisdog-goodsleep-drive-bed-double','9kgの犬。袋から出した途端に自分から入り、車でも自分から助手席に乗ったので、気に入ったようだと安心している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20250714:482b8f69:o20250709:s5'),
('parisdog-goodsleep-drive-bed-double','3kgのマルチーズ2頭が入っても余裕がある。ふかふかで見た目もおしゃれ、縫製もしっかりしていると評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20220611:b84074aa:o20220609:s5'),
('parisdog-goodsleep-drive-bed-double','4kgのトイプードル。防水カバーなので、吐いたり水をこぼしたりしても困らない。クッションがやわらかく車の振動も気にならないといい、カバーだけの単品販売を望んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20220611:482b8f69:o20220605:s5'),
('parisdog-goodsleep-drive-bed-double','3.5kgのヨーキー。厚いクッションが体を支え、小型犬でも縁越しに外の景色を楽しめるようだ。座席への取り付けと取り外しも簡単だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20230817:482b8f69:o20230725:s5'),
('parisdog-goodsleep-drive-bed-double','フレブル用。想像以上にふかふかで、生地は丈夫で水を弾く。愛犬の体調が急に崩れた日の帰り道、ベッドに収まって静かに休んでいたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20240528:482b8f69:o20240526:s5'),
('parisdog-goodsleep-drive-bed-double','10kgのダックスフンドでLを使用。側面の立ち上がりがしっかりした物を探していて、クッションの厚さにも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/317032_10000471/1.1/','rakuten','317032_10000471:20240720:482b8f69:o20240705:s5'),
('lealchum-drive-box-009m','怖がりの愛犬用。丈夫そうな作りが決め手になった。想像より大きかったものの、嫌がらずに入ってくれた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/','rakuten','437923_10000004:20260924:d844456e:o20260920:s5'),
('lealchum-drive-box-009m','7kgのチワックス。圧縮されて届いたが形はすぐ戻り、開けてすぐ中でゆったりしていた。クッションと敷きシーツの間にすき間がある点は気になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/','rakuten','437923_10000004:20260922:482b8f69:o20260920:s5'),
('lealchum-drive-box-009m','2kgのチワワ。クレートに入れると鳴いていたのが、このベッドでは落ち着いて過ごしている。大きさも合っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/','rakuten','437923_10000004:20260912:cce44cf8:o20260905:s5'),
('lealchum-drive-box-009m','コーギー用。開封後すぐにふくらみ、体がちょうど収まって、あご乗せの高さも合う。まだ車で使っていないので星は4にしたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/','rakuten','437923_10000004:20261127:482b8f69:o20261122:s4'),
('lealchum-drive-box-009m','思ったより大きかったが、3kgのパピヨンにはゆとりがあって十分だという。届くのも早かった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/','rakuten','437923_10000004:20261107:c4bc356e:o20261025:s4'),
('lealchum-drive-box-009m','3.5kgのトイプードル。縁を押してもへたらない作りで、中でくつろいで寝られる広さがある。家の中に置いても使えそうだと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/','rakuten','437923_10000004:20261013:482b8f69:o20261009:s5'),
('lealchum-drive-box-009m','7.7kgのミニチュアシュナウザー。展示会で実物を見てから購入した。ゆったりできる広さで作りもよく、本人も気に入った様子。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/','rakuten','437923_10000004:20260928:482b8f69:o20260923:s5'),
('lealchum-drive-box-009m','トイプードル用。配送のトラブルはあったが旅行の出発には間に合った。広さに余裕があり、ドライブ中もゆったり座ってリラックスしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/','rakuten','437923_10000004:20260711:d573d5d5:o20260707:s5'),
('lealchum-drive-box-009m','展示会で実物を確かめてから購入。柴犬でも十分な大きさで、作りがしっかりしていて乗り心地も良さそうだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/','rakuten','437923_10000004:20260626:85d30cdc:o20260621:s5'),
('lealchum-drive-box-009m','10kgのフレブルにサイズがぴったりで、デザインも気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/','rakuten','437923_10000004:20260603:0e2d10f2:o20260510:s5'),
('lealchum-drive-box-009m','部屋に置いたときは入らなかったのに、車に設置したらすんなり入った。作りがしっかりしていて、愛犬も心地よさそうにしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/437923_10000004/1.1/','rakuten','437923_10000004:20260912:482b8f69:o20260904:s5'),
('smileprice-drive-box-sml','4.2kgのヨーキーにMサイズでちょうどよく、軽自動車の助手席にもぎりぎり置けた。届いた直後はにおいが強かったが、数日風に当てると和らいだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20261013:482b8f69:o20261005:s4'),
('smileprice-drive-box-sml','小型犬だがLを選んで正解だった。届いてすぐ入って寝た。ビニールのにおいはあるものの気にならない範囲で、コンパクトに畳めるのも便利だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20260902:482b8f69:o20260827:s5'),
('smileprice-drive-box-sml','6kgと3kgのトイプードル2匹を入れても余裕がある。ひもで座席に固定できるので、移動中も安心していられる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20261027:482b8f69:o20261014:s5'),
('smileprice-drive-box-sml','前に使っていたボックスは型崩れしたが、Lは高さがあるので愛犬が縁に登らず中でくつろいでいる。ただ、登られたら形が崩れそうだとも感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20251218:482b8f69:o20251205:s5'),
('smileprice-drive-box-sml','フレブルを4頭飼っていて、後部座席で若い2頭を入れている。トイレシートを固定できるので足が汚れていても乗せやすく、天井のふたを開け閉めできるのも便利。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20260908:634a9710:o20260718:s5')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;

WITH new_sources(product_id,summary,source_type,source_url,source_platform,source_review_id) AS (
VALUES
('smileprice-drive-box-sml','11か月・6.3kgのジャックラッセルテリアの通院に使用。エリザベスカラーを着けた状態でも足を伸ばして休め、底にペットシーツを敷けるのも安心材料だった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20260620:482b8f69:o20260614:s4'),
('smileprice-drive-box-sml','成長すると10kgを超えそうだと獣医に言われた柴犬のため、Lを選んだ。折りたたみ式で組み立てが簡単で、犬は中で遊んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20260503:38057d85:o20260501:s5'),
('smileprice-drive-box-sml','車内で足をかけて外をのぞきたがる犬なので、フレーム入りの箱型を選んだ。フレームはもう少ししっかりしている方がよかったと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20260323:2ea70b2f:o20260317:s4'),
('smileprice-drive-box-sml','老犬を乗せるのに使用。側面のファスナーから抱いて出し入れでき、メッシュが日よけにもなる。畳むと薄くなる一方、シートの形によっては固定に工夫が要った。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20260303:3741ed84:o20260217:s5'),
('smileprice-drive-box-sml','年を取ってきた小型犬をゆったり寝かせたくて大きめを選び、ちょうどよかった。柄も気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20260620:482b8f69:o20260614:s5'),
('smileprice-drive-box-sml','フレブル2頭が寝られる広さ。犬が縁に脚をかけて窓の外を見るため、何年か使うと角が破れて骨組みが出てくるそうで、そのたびに買い替えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20260617:482b8f69:o20260607:s5'),
('smileprice-drive-box-sml','10kg弱の柴犬。狭いとかわいそうだとLにしたが、大きすぎたかもしれない。内側の手ざわりは良いが、においが強いので外で干してから使うつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20260606:482b8f69:o20260601:s4'),
('smileprice-drive-box-sml','ブルドッグ用で、これが3代目。強度があって重宝しているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/221746_10065635/1.1/','rakuten','221746_10065635:20260410:0a921a60:o20260404:s5'),
('iris-drive-box-pdfw30','子犬用。メッシュ越しに運転中も様子が見え、ふたがしっかり閉まるので飛び出すことはなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20250122:482b8f69:o20241219:s5'),
('iris-drive-box-pdfw30','生後3か月半・2.5kgのカニンヘンダックス。軽自動車の助手席にぴったりで、寝そべってもまだ余裕があり、おとなしく乗ってくれる。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20130728:799c5a1d:o20130723:s4'),
('iris-drive-box-pdfw30','3.5kgのチワワ。作りはしっかりしているが、飛び出し防止のリード2本が暴れたときに絡まり、首が締まりかけた。リードは1本で使うよう勧めている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20140613:482b8f69:o20140427:s4'),
('iris-drive-box-pdfw30','もうすぐ2歳のトイプードル。おとなしく座ってくれるが、Sサイズは体格によってはきつく、Mにすればよかったかもしれないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20160311:bbfb9e3d:o20160229:s4'),
('iris-drive-box-pdfw30','生後6か月・1.6kgのチワワ。クレートでは車酔いしていたが、これに替えてからは酔わず、走行中の安定感もある。座席への取り付けは少し手間だという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20200724:cb65817f:o20200719:s5'),
('iris-drive-box-pdfw30','ヨークシャーテリア用。実物の大きさが理想的で、手持ちのベッドのクッションも中に収まった。入口の壁はやや高めだが、一面だけ開けられるのが便利。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20210404:55da5d07:o20210402:s4'),
('iris-drive-box-pdfw30','3.5kgのマルーキー。ドライブ用だが、いざというときはキャリーにもなる。ファスナー式の組み立てはやや大変。素材が硬めなので、噛む子でも壊しにくそうだという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20200729:68e6fcfd:o20200727:s5'),
('iris-drive-box-pdfw30','生後7か月・2.2kgのチワワ。車酔いしやすいが、これに入れると酔わずにおとなしく過ごした。内側が明るく様子が見やすい点は、以前のプラスチック製クレートより良いとしている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20200604:0f6b073d:o20200530:s5'),
('iris-drive-box-pdfw30','3.2kgのチワワでSサイズでも余裕があり、助手席にすっぽり収まった。外の景色も見られる。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20200303:c6b075de:o20200301:s5'),
('iris-drive-box-pdfw30','1.6kgのチワワにはやや広めだが、運転中も箱の中で座っていて安心できる。組み立てのときのファスナーが上がりにくいのが不満。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20150401:692fd109:o20150314:s4'),
('iris-drive-box-pdfw30','チワワ用。高さがもう少しあればよかったという。2本の飛び出し防止リードが脚に絡まり、犬がかじってしまった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20140925:482b8f69:o20140921:s4'),
('iris-drive-box-pdfw30','生後4か月のチワワ。作りはしっかりしているが、何でも噛む時期でふちをかじるため、マットで隠している。キャリーでは吐いたことがあるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20140624:482b8f69:o20140608:s4'),
('iris-drive-box-pdfw30','商品自体に問題はなく安く買えたが、チワワが嫌がってなかなか慣れてくれない。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20131213:529aabba:o20131201:s4'),
('iris-drive-box-pdfw30','2.4kgのチワワ。丸くなれば収まるが、手足を伸ばして寝るには少し狭い。座っているときは小さめの方が体が振られにくいとも感じており、前のポケットにマチがあれば便利だと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20130221:482b8f69:o20130115:s4'),
('iris-drive-box-pdfw30','3kgのポメラニアンにちょうどよい大きさ。シートベルトを通して固定できる。レストランの椅子の上に置いてもおとなしくしていた。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20201024:3609c5c7:o20200921:s5'),
('iris-drive-box-pdfw30','ブリーダーから子犬を迎える日に使い、怖がらず車酔いもしなかった。上がメッシュで開け閉めしやすい。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/259394_10019672/1.1/','rakuten','259394_10019672:20201021:3aa908ae:o20201007:s5'),
('lucien-sayo-drive-box','ダックス2頭で使っても窮屈さはない。ただ犬が前足をかけると前面がへこむこと、本体が重いこと、価格が高いことは不満として挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20260517:482b8f69:o20250907:s4'),
('lucien-sayo-drive-box','助手席でワンコが落ち着いて乗ってくれる。底がやや硬いのでクッションを敷いて使用。側面がへこみやすいのが気になる点。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20080425:482b8f69:o20080418:s4'),
('lucien-sayo-drive-box','フレブル用。デザインと作りに満足しているが、届いたときの独特なにおいが少し気になった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20080414:482b8f69:o20080408:s5'),
('lucien-sayo-drive-box','ミニチュアダックス1匹。乗せている間も犬を気にせず運転できるようになり、見た目にも機能にも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20060914:482b8f69:o20060803:s5'),
('lucien-sayo-drive-box','大きめのミニチュアダックス2頭が入ってもまだ余裕がある。出入りは上のふたからだけで、前からは出し入れできない。値は張るが作りに見合うという評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20131117:482b8f69:o20130902:s5'),
('lucien-sayo-drive-box','生後9か月・3kgのポメラニアン。脚が長いのでMにして、伏せた姿勢にちょうど合った。軽自動車の助手席だと入りきらないかもしれないと注意している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20140825:3bb10d62:o20140816:s5'),
('lucien-sayo-drive-box','2.5kgのミニチュアダックスの男の子。中で落ち着いてくれるので安心して運転できる。上ぶたの革ベルトが短く、ふたのファスナーを閉めるのに手間取る点は不満。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20170909:c15c380d:o20170904:s5'),
('lucien-sayo-drive-box','2.1kgのチワワ用で、助手席に合うサイズ。組み立てはやや面倒。5.7kgのプードルと2匹一緒に入れるのは無理だったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20141225:1c82258a:o20141012:s5'),
('lucien-sayo-drive-box','4.5kgのミニチュアダックスにMサイズ。大きさに余裕があり、デザインも良い。価格は高いが納得しているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20141005:482b8f69:o20140924:s5'),
('lucien-sayo-drive-box','4.1kgのトイプードル。上ぶたが付いていて見た目も可愛く、作りもしっかり。値段は高めと書き添えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20210520:8a47d20e:o20210511:s5'),
('lucien-sayo-drive-box','4kgのマルプー用にMを買い、その後迎えた1kgほどの2匹目と一緒に乗せても余裕がある。見た目も気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20200706:482b8f69:o20200401:s4'),
('lucien-sayo-drive-box','子犬を迎えてから車で使用。座面の下にあるリード用の金具が、横になったときに当たって痛そうなので、ペットシーツを敷いて対策している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20200613:25e58030:o20200604:s5'),
('lucien-sayo-drive-box','チワワ2匹。自分から入ってすぐに慣れた。デザインにも作りにも満足しているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20170715:482b8f69:o20170712:s5'),
('lucien-sayo-drive-box','プードル1匹で使用。側面に前足やあごをかけるとしなるので、かっちりした箱を求める人には向かないとしている。それでもドライブは楽しく過ごせた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20170528:482b8f69:o20170503:s4'),
('lucien-sayo-drive-box','トイプードルの子犬2匹に十分な広さで、見た目も可愛い。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/215445_10000303/1.1/','rakuten','215445_10000303:20080823:482b8f69:o20080813:s5'),
('next-online-drive-seat-hammock','4.0kgと4.6kgのチワワ2頭を乗せ、夏の長距離移動で使用。底板が硬く犬が足元へ落ちにくいうえ、エアコンの風も後ろまで届き、長時間でも体調を崩さず眠れていたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20260729:482b8f69:o20260715:s5'),
('next-online-drive-seat-hammock','ラブラドールを乗せるためスペーシアギアの後部座席に設置し、下にコンパネを敷いている。この車の後部座席にはサイズがきつめだったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20260518:de1c82a3:o20260324:s4'),
('next-online-drive-seat-hammock','ハスキーとラブラドールミックスの2頭用。底板がしっかりしていて、ファスナーも動かしやすい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20261021:482b8f69:o20261018:s5'),
('next-online-drive-seat-hammock','ペキニーズ用にヤリスクロスで使用。高さと横幅が足りず、上の方がたるんでしまった。届くのは早かった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20261016:482b8f69:o20261014:s4'),
('next-online-drive-seat-hammock','作りがしっかりしていて、においもほとんど気にならない。両端に人が座れるよう中板と生地を切って加工したので見た目は悪いが、愛犬は落ち着いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20260808:482b8f69:o20260730:s5'),
('next-online-drive-seat-hammock','13kgの犬が乗っても頑丈で、汚れが付きにくく、くつろげる広さもあるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20260731:482b8f69:o20260728:s5'),
('next-online-drive-seat-hammock','以前は後部座席にひざ掛けを敷いて代用していた。これに替えて、愛犬と安心してドライブに出かけられるようになったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20260731:bb793d96:o20260730:s5'),
('next-online-drive-seat-hammock','子犬を乗せてルーミーで使用。カーブや坂道でもよろけず、かじられても今のところ傷は付いていない。たるむ箇所があることと、素材のにおいが強めな点で星を1つ減らした。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20260712:482b8f69:o20260711:s4'),
('next-online-drive-seat-hammock','ラブラドール用。車内と愛犬の毛色に合わせて黒を選び、安定感と素材の質にも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20260618:0b74858c:o20260610:s5'),
('next-online-drive-seat-hammock','FREEDの後部座席で使用。中板がしっかりしていて振動がやわらぎ、愛犬が足元に落ちる心配もなくなった。雨の日に設置したときも生地が水をはじいた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20260424:482b8f69:o20260414:s5'),
('next-online-drive-seat-hammock','大型犬用。サイズはほぼぴったりで全体には満足しているが、大型犬には底板がもう少し厚いとありがたいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20261126:1b4ed493:o20261122:s4')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;

WITH new_sources(product_id,summary,source_type,source_url,source_platform,source_review_id) AS (
VALUES
('next-online-drive-seat-hammock','24kgの大型犬を乗せて大型SUVに設置。座面の板がしっかりしていて、前面メッシュのファスナーも開け閉めしやすい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20261122:4d1d94d2:o20261118:s5'),
('next-online-drive-seat-hammock','大型犬2匹を乗せても余裕があり、抜け毛の片付けが楽になった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20261112:1c6f6fd2:o20261107:s4'),
('next-online-drive-seat-hammock','フリードの後部座席にぴったりで、アシストグリップがなくても取り付けられた。底が硬いので犬も動きやすそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20261107:482b8f69:o20261101:s4'),
('next-online-drive-seat-hammock','マツダCX-5にぴったり合い、作りも想像以上にしっかりしている。愛犬を乗せたあとの抜け毛の掃除に悩まなくなった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20261014:0f10aeb4:o20261013:s5'),
('next-online-drive-seat-hammock','大きくなってクレートに入らなくなった飼い犬のために購入。周りを見渡しながらゆったり寝られるようになった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/372877_10000275/1.1/','rakuten','372877_10000275:20260926:482b8f69:o20260820:s5'),
('plusnao-dog-seatbelt','4.8kgのおとなしいポメラニアン。座席に慣れてきたので、初めてシートベルトでつないでみた。これが2本目。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/','rakuten','242190_10158946:20180530:c14d411e:o20180521:s5'),
('plusnao-dog-seatbelt','車好きのポメラニアン。以前はケースに入れて乗せていたが、助手席がお気に入りになったので購入した。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/','rakuten','242190_10158946:20170620:c14d411e:o20170614:s5'),
('plusnao-dog-seatbelt','生後8か月のゴールデンレトリバー。力が強く落ち着きがないので心配したが、問題なく使えた。値段も手頃だった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/','rakuten','242190_10158946:20200309:482b8f69:o20200222:s4'),
('plusnao-dog-seatbelt','生後5か月・5kgの柴犬。以前は車の枕にリードを巻き付けていたが、これは軽自動車の後部座席のシートベルト差し込み口にカチッとはまり、長さも調整できて便利。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/','rakuten','242190_10158946:20191229:dbecdb4c:o20191221:s5'),
('plusnao-dog-seatbelt','車での外出が増えて探していた。安く手に入り、柴犬もきちんとつないでおける。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/','rakuten','242190_10158946:20180917:876fa526:o20180914:s5'),
('plusnao-dog-seatbelt','美容院への移動で使用。最初は暴れたものの、すぐ落ち着いておとなしくなった。ひもはしっかりしているという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/','rakuten','242190_10158946:20180803:482b8f69:o20180731:s5'),
('plusnao-dog-seatbelt','小型犬を助手席に乗せたら、いちばん短くしても長すぎて運転中に膝へ乗ってきてしまい危なかった。後部座席なら、クレートより自由に動けて犬も楽そうだという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/','rakuten','242190_10158946:20180316:b6e56cd6:o20180218:s4'),
('plusnao-dog-seatbelt','後部座席をワンコ専用にしており、座席の間から顔を出して運転を邪魔されることがなくなった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/','rakuten','242190_10158946:20170909:372f8c21:o20170905:s5'),
('plusnao-dog-seatbelt','レガシィとパジェロミニの両方で問題なく使えた。安価で、ワンコの安全や道路交通法の面でも役立ちそうだとしている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10158946/1.1/','rakuten','242190_10158946:20170312:600da45a:o20170305:s5'),
('civillife-dog-seatbelt','後部座席が定位置の小型犬。シートベルトの差し込み口に問題なくはまり、リードをヘッドレストに掛けていた頃より安全になったと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/','rakuten','379785_10000599:20260718:482b8f69:o20260715:s5'),
('civillife-dog-seatbelt','大型犬に使っても丈夫で、安心して任せられるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/','rakuten','379785_10000599:20250903:482b8f69:o20250828:s5'),
('civillife-dog-seatbelt','リードを手で持たずに済み、飛び出しの心配が減った。長さの調整が簡単で、伸縮するぶん愛犬の体への負担も少なそうに見える。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/','rakuten','379785_10000599:20250610:b7138576:o20250605:s5'),
('civillife-dog-seatbelt','同乗中の愛犬を固定できるので安心して運転できる。初めは動き回っていたが、そのうち助手席に座っているようになった。頑丈さにも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/','rakuten','379785_10000599:20230326:734bc556:o20230306:s5'),
('civillife-dog-seatbelt','1.5kgと8kgのトイプードル2頭用に2本購入。小さくて持ち運びやすく、ひもは頑丈でバックルの抜き差しもスムーズ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/','rakuten','379785_10000599:20231219:2041b2de:o20231210:s4'),
('civillife-dog-seatbelt','約17kgの中型犬（メス）。長めなので助手席でもゆったりでき、長さも調整できる。古い型のエクストレイルのシートベルトにも問題なく差し込めた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/','rakuten','379785_10000599:20210617:0a282d72:o20210604:s5'),
('civillife-dog-seatbelt','生後5か月の大きめの中型犬。クレートでは暴れて危ないので、後部座席にマットを敷いてこれでつないだところ、飛び出しを防げて運転に集中できた。クレートを隣に固定するにはもう少し長さが欲しく、首輪よりハーネスにつなぐ方が快適かもしれないとも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/','rakuten','379785_10000599:20221117:482b8f69:o20220930:s4'),
('civillife-dog-seatbelt','小型犬を助手席に乗せている。いちばん短くしてもやや長いが、おとなしく座っているので困ってはいない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/','rakuten','379785_10000599:20220309:1c528855:o20220305:s5'),
('civillife-dog-seatbelt','犬の飛び出しを防ぐ目的で購入し、安心して乗せられるようになったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/','rakuten','379785_10000599:20241211:482b8f69:o20241209:s5'),
('civillife-dog-seatbelt','ベルトの差し込み口にはしっかりはまる。伸縮はするものの、もう少し長くできればさらに良かったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/379785_10000599/1.1/','rakuten','379785_10000599:20251216:482b8f69:o20251108:s4')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
