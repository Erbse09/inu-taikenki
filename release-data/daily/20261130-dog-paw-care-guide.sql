-- 毎日小記事（2026-11-30）：犬の肉球ケア用クリーム・バーム（/dog-paw-care-guide）
-- 変更理由：小記事「犬の肉球ケア｜冬の乾燥・舐める子に使うクリームとバーム」の商品3件と、楽天市場の公開購入者レビュー17件の要約を追加する（追加のみ）。
-- 出典：各商品の楽天市場レビュー一覧ページ1ページ目。Amazonのレビューは使わない。猫のみ・動物種不明の投稿は使わない。
-- 出典ID：簡易方式（本文の指紋なし）17行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。ハッシュ＝表示名（末尾の「さん」を除く。匿名投稿は「購入者」）のsha256先頭8桁。表示名そのものは保存しない。
-- 想定追加件数：products 3 / reviews 17 / review_sources 17。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：登録17行すべてを別の取得で開き直して照合（100%）。星の数が一致しなかった1行（わんちゃんライフ・2026/08/03・星5と読んだが再確認では星4）は除外。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が出典ページで読めた本文から作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('wanchan-life-mitsurou-balm', 'わんちゃんライフ シアわせのみつろうバーム（犬用・肉球ケア）', 'dog-paw-care', 'https://www.amazon.co.jp/s?k=%E3%82%8F%E3%82%93%E3%81%A1%E3%82%83%E3%82%93%E3%83%A9%E3%82%A4%E3%83%95+%E3%82%B7%E3%82%A2%E3%82%8F%E3%81%9B%E3%81%AE%E3%81%BF%E3%81%A4%E3%82%8D%E3%81%86%E3%83%90%E3%83%BC%E3%83%A0+%E8%82%89%E7%90%83&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('zakka-ism-nikukyu-cream-30g', '雑貨イズム 肉球クリーム 30g（天然みつろうのペットバーム）', 'dog-paw-care', 'https://www.amazon.co.jp/s?k=%E9%9B%91%E8%B2%A8%E3%82%A4%E3%82%BA%E3%83%A0+%E8%82%89%E7%90%83%E3%82%AF%E3%83%AA%E3%83%BC%E3%83%A0+30g&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('mofuwa-nikukyu-cream-30g', 'mofuwa 肉球クリーム 30g（ジェルタイプ・日本製）', 'dog-paw-care', 'https://www.amazon.co.jp/s?k=mofuwa+%E8%82%89%E7%90%83%E3%82%AF%E3%83%AA%E3%83%BC%E3%83%A0+30g&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('wanchan-life-mitsurou-balm','甲斐犬',NULL,NULL,'winter','7歳の甲斐犬の飼い主。寒さで肉球が傷み、散歩を控えるよう言われていた時期に購入し、塗ると肉球につやが出たという。「舐めても安心」という説明書きが決め手になったと述べている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000042/1.1/'),
('wanchan-life-mitsurou-balm','チワワ',NULL,NULL,'lick daily','約1年前から肉球まわりを舐めて赤くしていたチワワに使用。散歩から帰ったあとに塗ってマッサージするのが習慣になり、いまは赤くならなくなったそうだ。伸びのよさも気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000042/1.1/'),
('wanchan-life-mitsurou-balm','ミニチュアシュナウザー',NULL,NULL,'lick','1歳のミニチュアシュナウザーに靴を履かせていたが、すぐ破れてしまうためクリームに切り替えた。いつも肉球を舐めていた子が、塗ってからは舐めなくなり、しっとりすべすべになったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000042/1.1/'),
('wanchan-life-mitsurou-balm','ペキニーズ',NULL,NULL,'winter lick','冬の散歩のあと肉球から血がにじむようになったペキニーズの女の子に、ブラッシングのついでに塗り込んだ。嫌がりはしないが、舐め取ってしまうこともある。それでも散歩後の出血はなくなり、肉球も柔らかくなったとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000042/1.1/'),
('wanchan-life-mitsurou-balm',NULL,NULL,NULL,'lick','1歳半の犬（投稿には「ボーダー」とのみ記載）で2回目の購入。真夏の散歩で硬くなった肉球が、日に数回塗るうちにふっくらしてきた。塗った足をとてもよく舐めるが、バームの硬さは苦にならず、たっぷり使いたいときは容器の表面を少し削っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000042/1.1/'),
('zakka-ism-nikukyu-cream-30g',NULL,NULL,NULL,'senior multi lick','18歳の老犬と4歳の犬を飼う家庭の投稿。塗ると独特の香りがある。老犬は舐めないものの、4歳の犬が老犬の肉球を舐めてしまうため、効果はいまひとつと受け止めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/'),
('zakka-ism-nikukyu-cream-30g',NULL,NULL,NULL,'lick','1歳の犬が肉球をよく舐めるため購入。香りはほとんど気にならない。塗ればやはり舐められてしまうが、無添加で日本製という点と、バームなので長持ちする点を評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/'),
('zakka-ism-nikukyu-cream-30g',NULL,NULL,NULL,'storage','以前買った缶は、開けてしばらくすると酸化したような臭いが出たため捨てたという。買い直したあとは、プラスチックのスプーンの背で必要な量だけ削って手の甲に出し、残りは冷蔵庫で保管したところ、臭いは出ず1缶を使い切れた。手の甲に出した分を犬の肉球に塗っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/'),
('zakka-ism-nikukyu-cream-30g','豆柴',NULL,NULL,'lick sizing','豆柴の飼い主。塗っている間じゅう犬が舐めていて、味が気に入っているようだと感じた。室内で暮らしていても肉球がかなり乾燥するため、毎日ケアするなら大きいサイズにすればよかったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/'),
('zakka-ism-nikukyu-cream-30g',NULL,NULL,NULL,'lick','肉球がカサカサで床で滑りそうだったため購入。香りが気になるのか、1回塗っただけで犬が舐めてしまい、使うのをやめたという。商品自体は悪くないと考えていて、残りは自分用の保湿に回すとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/'),
('zakka-ism-nikukyu-cream-30g',NULL,NULL,NULL,'senior','年を重ねた犬の肉球が硬くなっていたが、塗るようになってからふわふわになったという短い感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/'),
('mofuwa-nikukyu-cream-30g',NULL,NULL,NULL,'texture container','ケア中に犬が足を蹴った拍子に容器が倒れ、中身がこぼれたが、カーペットについたクリームは意外ときれいに取れた。さらっとなじみ、ノズル式と違って平たい容器なので最後まで使い切れる点も評価。乾燥対策に欠かせないと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/'),
('mofuwa-nikukyu-cream-30g','イタリアン・グレーハウンド',NULL,NULL,'senior daily','購入8回目のリピーター。足腰の弱りが目立ってきた17歳のイタリアン・グレーハウンドのために使い始め、肉球が目に見えて柔らかくなり、保湿も実感できたという。マッサージの時間がスキンシップにもなり、18歳になった今も毎日続けている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/'),
('mofuwa-nikukyu-cream-30g',NULL,NULL,NULL,'lick texture','以前使った固めのオイル系は塗りにくくテカりが残ったが、このクリームは塗りやすくべたつかない。塗っている最中は舐められるものの、塗り終えると舐めなかった。1回でも柔らかくしっとりしたとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/'),
('mofuwa-nikukyu-cream-30g',NULL,'large',NULL,'slip handling','12歳・27kgの犬が、ひんやりマットの上で足が滑ることがあるため使い始めた。なじみがよくベタつきは少ない。足先を触られるのが苦手な子なので、少しずつ慣らしながら続けている。初めての購入で、効果が出ればリピートするつもり。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/'),
('mofuwa-nikukyu-cream-30g',NULL,NULL,NULL,'multi','1歳5か月の「シュナ」2匹を飼う家庭。男の子のほうは肉球がもともとガサつき、足を拭くと痛がっていた。届いてすぐ使い始めると、だいぶ良くなってぷにぷにになったそうだ。口コミでは効く・効かないが分かれていたが、うちでは効果があったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/'),
('mofuwa-nikukyu-cream-30g',NULL,NULL,NULL,'price','別のクリームでは肉球のカサつきが良くならず、こちらに買い直した。値段は高めと感じている。それでも、一部が硬くなっていた肉球は少しずつ良くなってきて、うちの犬には合っているとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/')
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
('wanchan-life-mitsurou-balm','7歳の甲斐犬の飼い主。寒さで肉球が傷み、散歩を控えるよう言われていた時期に購入し、塗ると肉球につやが出たという。「舐めても安心」という説明書きが決め手になったと述べている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000042/1.1/','rakuten','394896_10000042:20251205:0ce6a4d9:o20251204:s5'),
('wanchan-life-mitsurou-balm','約1年前から肉球まわりを舐めて赤くしていたチワワに使用。散歩から帰ったあとに塗ってマッサージするのが習慣になり、いまは赤くならなくなったそうだ。伸びのよさも気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000042/1.1/','rakuten','394896_10000042:20260913:fc4756c5:o20260907:s5'),
('wanchan-life-mitsurou-balm','1歳のミニチュアシュナウザーに靴を履かせていたが、すぐ破れてしまうためクリームに切り替えた。いつも肉球を舐めていた子が、塗ってからは舐めなくなり、しっとりすべすべになったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000042/1.1/','rakuten','394896_10000042:20260216:54dd0fea:o20260211:s5'),
('wanchan-life-mitsurou-balm','冬の散歩のあと肉球から血がにじむようになったペキニーズの女の子に、ブラッシングのついでに塗り込んだ。嫌がりはしないが、舐め取ってしまうこともある。それでも散歩後の出血はなくなり、肉球も柔らかくなったとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000042/1.1/','rakuten','394896_10000042:20260204:61a74876:o20260127:s5'),
('wanchan-life-mitsurou-balm','1歳半の犬（投稿には「ボーダー」とのみ記載）で2回目の購入。真夏の散歩で硬くなった肉球が、日に数回塗るうちにふっくらしてきた。塗った足をとてもよく舐めるが、バームの硬さは苦にならず、たっぷり使いたいときは容器の表面を少し削っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000042/1.1/','rakuten','394896_10000042:20261001:3f82a7c7:o20260920:s5'),
('zakka-ism-nikukyu-cream-30g','18歳の老犬と4歳の犬を飼う家庭の投稿。塗ると独特の香りがある。老犬は舐めないものの、4歳の犬が老犬の肉球を舐めてしまうため、効果はいまひとつと受け止めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/','rakuten','373343_10000016:20261018:6550fb7a:o20261013:s4'),
('zakka-ism-nikukyu-cream-30g','1歳の犬が肉球をよく舐めるため購入。香りはほとんど気にならない。塗ればやはり舐められてしまうが、無添加で日本製という点と、バームなので長持ちする点を評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/','rakuten','373343_10000016:20260506:5edad35f:o20260503:s5'),
('zakka-ism-nikukyu-cream-30g','以前買った缶は、開けてしばらくすると酸化したような臭いが出たため捨てたという。買い直したあとは、プラスチックのスプーンの背で必要な量だけ削って手の甲に出し、残りは冷蔵庫で保管したところ、臭いは出ず1缶を使い切れた。手の甲に出した分を犬の肉球に塗っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/','rakuten','373343_10000016:20261117:580261c8:o20261109:s5'),
('zakka-ism-nikukyu-cream-30g','豆柴の飼い主。塗っている間じゅう犬が舐めていて、味が気に入っているようだと感じた。室内で暮らしていても肉球がかなり乾燥するため、毎日ケアするなら大きいサイズにすればよかったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/','rakuten','373343_10000016:20260922:4f48ba29:o20260730:s4'),
('zakka-ism-nikukyu-cream-30g','肉球がカサカサで床で滑りそうだったため購入。香りが気になるのか、1回塗っただけで犬が舐めてしまい、使うのをやめたという。商品自体は悪くないと考えていて、残りは自分用の保湿に回すとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/','rakuten','373343_10000016:20260915:580261c8:o20260815:s4'),
('zakka-ism-nikukyu-cream-30g','年を重ねた犬の肉球が硬くなっていたが、塗るようになってからふわふわになったという短い感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/373343_10000016/1.1/','rakuten','373343_10000016:20260527:580261c8:o20260510:s5'),
('mofuwa-nikukyu-cream-30g','ケア中に犬が足を蹴った拍子に容器が倒れ、中身がこぼれたが、カーペットについたクリームは意外ときれいに取れた。さらっとなじみ、ノズル式と違って平たい容器なので最後まで使い切れる点も評価。乾燥対策に欠かせないと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/','rakuten','386714_10000069:20260201:15125f00:o20251110:s5'),
('mofuwa-nikukyu-cream-30g','購入8回目のリピーター。足腰の弱りが目立ってきた17歳のイタリアン・グレーハウンドのために使い始め、肉球が目に見えて柔らかくなり、保湿も実感できたという。マッサージの時間がスキンシップにもなり、18歳になった今も毎日続けている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/','rakuten','386714_10000069:20261011:28b7dd6b:o20261005:s5'),
('mofuwa-nikukyu-cream-30g','以前使った固めのオイル系は塗りにくくテカりが残ったが、このクリームは塗りやすくべたつかない。塗っている最中は舐められるものの、塗り終えると舐めなかった。1回でも柔らかくしっとりしたとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/','rakuten','386714_10000069:20260814:580261c8:o20260810:s5'),
('mofuwa-nikukyu-cream-30g','12歳・27kgの犬が、ひんやりマットの上で足が滑ることがあるため使い始めた。なじみがよくベタつきは少ない。足先を触られるのが苦手な子なので、少しずつ慣らしながら続けている。初めての購入で、効果が出ればリピートするつもり。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/','rakuten','386714_10000069:20260706:72aa5902:o20260702:s5'),
('mofuwa-nikukyu-cream-30g','1歳5か月の「シュナ」2匹を飼う家庭。男の子のほうは肉球がもともとガサつき、足を拭くと痛がっていた。届いてすぐ使い始めると、だいぶ良くなってぷにぷにになったそうだ。口コミでは効く・効かないが分かれていたが、うちでは効果があったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/','rakuten','386714_10000069:20260504:580261c8:o20260420:s5'),
('mofuwa-nikukyu-cream-30g','別のクリームでは肉球のカサつきが良くならず、こちらに買い直した。値段は高めと感じている。それでも、一部が硬くなっていた肉球は少しずつ良くなってきて、うちの犬には合っているとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/386714_10000069/1.1/','rakuten','386714_10000069:20261012:580261c8:o20260912:s4')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
