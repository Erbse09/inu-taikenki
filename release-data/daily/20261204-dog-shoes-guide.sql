-- 毎日小記事（2026-12-04）：犬の靴・靴下（/dog-shoes-guide）
-- 変更理由：小記事「犬の靴・靴下の選び方」の商品4件と、楽天市場の公開購入者レビュー18件の要約を追加する（追加のみ）。
-- 出典：各商品の楽天市場レビュー一覧ページ1ページ目。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）18行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない。
-- 想定追加件数：products 4 / reviews 18 / review_sources 18。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：登録候補20件すべて（100%）を別の取得で開き直して照合し、投稿日・星・注文日・表示名・内容の要点が一致した18件のみ登録。
--   除外2件：Pulinの1件（テープ式の靴について、1回目と2回目の読み取りで内容が食い違った）、アニビアワークスの1件（脱げた回数が1回目「一度」と2回目「数回」で食い違った）。
--   一致した投稿でも、2回の読み取りの片方にしか出てこない細部（体重・理由づけなど）は要約から外した。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が出典ページで読めた本文から作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('pulin-dog-shoes-4pc', 'Pulin ドッグシューズ（4足入り・メッシュ／防水、0〜4号）', 'dog-shoes', 'https://www.amazon.co.jp/s?k=Pulin+%E7%8A%AC+%E9%9D%B4+%E3%83%89%E3%83%83%E3%82%B0%E3%82%B7%E3%83%A5%E3%83%BC%E3%82%BA+4%E8%B6%B3&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('aniviaworks-dog-shoes', 'アニビアワークス ドッグシューズ（ゴム底・TypeA／TypeB、S〜XL）', 'dog-shoes', 'https://www.amazon.co.jp/s?k=%E3%82%A2%E3%83%8B%E3%83%93%E3%82%A2%E3%83%AF%E3%83%BC%E3%82%AF%E3%82%B9+%E7%8A%AC+%E9%9D%B4+%E3%83%89%E3%83%83%E3%82%B0%E3%82%B7%E3%83%A5%E3%83%BC%E3%82%BA&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('plusnao-dog-boots-soft', 'Plus Nao 犬用ドッグブーツ（布製・起毛あり／なし、1〜6号）', 'dog-shoes', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E9%9D%B4+%E3%83%89%E3%83%83%E3%82%B0%E3%83%96%E3%83%BC%E3%83%84+%E8%A3%8F%E8%B5%B7%E6%AF%9B+%E3%83%89%E3%83%AD%E3%83%BC%E3%82%B3%E3%83%BC%E3%83%89+%E5%B0%8F%E5%9E%8B%E7%8A%AC&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('paks-skitter-dog-socks', 'PAKS skitter（スキッター）滑り止め付き犬用靴下 2個入', 'dog-shoes', 'https://www.amazon.co.jp/s?k=skitter+%E3%82%B9%E3%82%AD%E3%83%83%E3%82%BF%E3%83%BC+%E7%8A%AC+%E9%9D%B4%E4%B8%8B+%E6%BB%91%E3%82%8A%E6%AD%A2%E3%82%81&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('pulin-dog-shoes-4pc','ミニチュアシュナウザー',NULL,NULL,'daily','ミニチュアシュナウザーにとって初めての靴で、4号を選んだ。散歩の途中で一度脱げたものの、履かせ方の問題だろうと受け止めている。反射テープで夜も安心でき、手入れが簡単な点も評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/419985_10000003/1.1/'),
('pulin-dog-shoes-4pc','ミニチュアダックスフンド',NULL,NULL,'daily','4kgのミニチュアダックスに、前足は3号・後ろ足は2号と分けて履かせ、毎日の散歩に使っている。ベルトを締めないと脱げるが、締めても嫌がらない。つま先の一部がすり減ってきたのは気になるところ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/419985_10000003/1.1/'),
('pulin-dog-shoes-4pc','マルプー',NULL,NULL,'daily','肉球から血が出たのをきっかけに、2歳・3.8kgのマルプーに初めて履かせた。最初は歩き方がぎこちなかったものの、外では普通に歩けるように。ただ走ると脱げるため、飼い主側も履かせ方の練習がいると感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/419985_10000003/1.1/'),
('pulin-dog-shoes-4pc',NULL,NULL,NULL,'daily','前に使っていた同じ靴が傷んで買い直し。2号から1号に下げたらぴったりになり、激しく走っても脱げなくなった。気になるのはマジックテープの端がほつれて、くっつく力が弱っていくところ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/419985_10000003/1.1/'),
('aniviaworks-dog-shoes','ビションフリーゼ',NULL,NULL,'daily','7kgを超えるビションフリーゼ。最初のMは小さく、Lに買い直したらしっかり履けて、踏ん張って歩けるようになった。しかし1週間ほどで足の甲が赤くなり、いまは履かせるのをお休みしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000115/1.1/'),
('aniviaworks-dog-shoes',NULL,NULL,NULL,'daily','素材や作りは良く、愛犬も嫌がらずに散歩できた。困ったのは後ろ足だけが何度も脱げることで、ベルトをきつく締め直しても変わらなかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000115/1.1/'),
('aniviaworks-dog-shoes','トイプードル',NULL,NULL,'senior','目の見えない14歳のトイプードル（7kg超）。XLは大きすぎてLに替えたところぴったりで、しっかり固定できて脱げない。肉球の荒れ対策になり、本人も散歩を喜んでいるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000115/1.1/'),
('aniviaworks-dog-shoes','マルチーズ',NULL,NULL,'multi-dog daily','マルチーズのきょうだい犬に使用。おとなしく履いてくれて、散歩を楽しめている。難点として挙げていたのは、暑くなると靴の中がにおってくること。予備用にもう一足買うつもりでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000115/1.1/'),
('plusnao-dog-boots-soft','ポメラニアン・キャバリア',NULL,NULL,'multi-dog','2.3kgのポメラニアンは普通の靴だと最小サイズでも脱げるため、この柔らかい靴を使っている。ただ使ううちに底が破れ、布なので濡れやすいとして防水スプレーを勧める。6kgのキャバリアでは短期間で破れ、元気に走る子よりおとなしく歩く子向きとの見方。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10179457/1.1/'),
('plusnao-dog-boots-soft','トイプードル系',NULL,NULL,'daily','5kg前後のトイプードル系。採寸では2号に見えたが、1号のほうが脱げにくく歩きも安定したので、このサイズで買い続けている。起毛タイプで、寒い時期も暖かそうだと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10179457/1.1/'),
('plusnao-dog-boots-soft',NULL,NULL,NULL,'daily','雪国在住。足が冷えると片足を上げるしぐさが出るため使い始めた。柔らかくて履かせやすい反面、走ると脱げるのでマジックテープで補強している。散歩から戻っても肉球が冷たくなっていない点に満足。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10179457/1.1/'),
('plusnao-dog-boots-soft','チワワ',NULL,NULL,'daily','1.8kgのチワワにボアタイプの1号。少し大きいので走ると脱げるが、普通に歩く分には問題がない。冬の散歩でも足が冷たくならず、傷みは早そうでも、この値段なら1シーズン持てば十分という考え。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10179457/1.1/'),
('plusnao-dog-boots-soft',NULL,NULL,NULL,'daily','サイズはぴったりで、届くのも早かった。一方、内側の布の縫い目や切れ端の始末が雑で、足裏に当たって違和感が出そうなため、手を加えてから使うつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10179457/1.1/'),
('paks-skitter-dog-socks','トイプードル',NULL,NULL,'senior','足腰が弱った18歳のトイプードルに、前後の足ともリピートでそろえた。XSでも大きめに感じていて、さらに小さいXXSサイズを望んでいる。価格の高さもあって、評価は星4にとどめた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/353810_10000135/1.1/'),
('paks-skitter-dog-socks','柴犬',NULL,NULL,'senior','老犬の柴犬のフローリング対策で、前足はS、後ろ足はXSを選んだ。床で滑りにくくなった一方、履かせるのには慣れが必要だった。耐久性はこれから見ていくという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/353810_10000135/1.1/'),
('paks-skitter-dog-socks','フレンチブルドッグ',NULL,NULL,'mischief','10kgのフレンチブルドッグの肉球のけがを守るために購入。サイズはぴったりだったが、噛む癖があっておとなしく履いていてくれず、少しずつ慣らしていく予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/353810_10000135/1.1/'),
('paks-skitter-dog-socks',NULL,NULL,NULL,'senior','足腰が弱ってきた愛犬用。デザインのかわいさと、上下に付いた滑り止めは気に入った。ところが履かせてもするっと抜けてしまい、もうひとつ下のサイズがあれば、と感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/353810_10000135/1.1/'),
('paks-skitter-dog-socks','トイプードル',NULL,NULL,'senior','室内で滑ることが増えた15歳・3.4kgのトイプードルにXSを購入。両面の滑り止めがあり、脱げにくく履かせやすい。値段の高さを理由に星を1つ減らしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/353810_10000135/1.1/')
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
('pulin-dog-shoes-4pc','ミニチュアシュナウザーにとって初めての靴で、4号を選んだ。散歩の途中で一度脱げたものの、履かせ方の問題だろうと受け止めている。反射テープで夜も安心でき、手入れが簡単な点も評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/419985_10000003/1.1/','rakuten','419985_10000003:20251209:6b040e43:o20251205:s4'),
('pulin-dog-shoes-4pc','4kgのミニチュアダックスに、前足は3号・後ろ足は2号と分けて履かせ、毎日の散歩に使っている。ベルトを締めないと脱げるが、締めても嫌がらない。つま先の一部がすり減ってきたのは気になるところ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/419985_10000003/1.1/','rakuten','419985_10000003:20260723:21c3e30e:o20260720:s4'),
('pulin-dog-shoes-4pc','肉球から血が出たのをきっかけに、2歳・3.8kgのマルプーに初めて履かせた。最初は歩き方がぎこちなかったものの、外では普通に歩けるように。ただ走ると脱げるため、飼い主側も履かせ方の練習がいると感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/419985_10000003/1.1/','rakuten','419985_10000003:20260125:b60c5358:o20260118:s4'),
('pulin-dog-shoes-4pc','前に使っていた同じ靴が傷んで買い直し。2号から1号に下げたらぴったりになり、激しく走っても脱げなくなった。気になるのはマジックテープの端がほつれて、くっつく力が弱っていくところ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/419985_10000003/1.1/','rakuten','419985_10000003:20261127:bfbe3e1b:o20261111:s4'),
('aniviaworks-dog-shoes','7kgを超えるビションフリーゼ。最初のMは小さく、Lに買い直したらしっかり履けて、踏ん張って歩けるようになった。しかし1週間ほどで足の甲が赤くなり、いまは履かせるのをお休みしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000115/1.1/','rakuten','412632_10000115:20260801:482b8f69:o20260719:s4'),
('aniviaworks-dog-shoes','素材や作りは良く、愛犬も嫌がらずに散歩できた。困ったのは後ろ足だけが何度も脱げることで、ベルトをきつく締め直しても変わらなかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000115/1.1/','rakuten','412632_10000115:20260317:13ba0ffd:o20260306:s4'),
('aniviaworks-dog-shoes','目の見えない14歳のトイプードル（7kg超）。XLは大きすぎてLに替えたところぴったりで、しっかり固定できて脱げない。肉球の荒れ対策になり、本人も散歩を喜んでいるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000115/1.1/','rakuten','412632_10000115:20260302:bf0b021f:o20260201:s5'),
('aniviaworks-dog-shoes','マルチーズのきょうだい犬に使用。おとなしく履いてくれて、散歩を楽しめている。難点として挙げていたのは、暑くなると靴の中がにおってくること。予備用にもう一足買うつもりでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/412632_10000115/1.1/','rakuten','412632_10000115:20260619:482b8f69:o20260510:s5'),
('plusnao-dog-boots-soft','2.3kgのポメラニアンは普通の靴だと最小サイズでも脱げるため、この柔らかい靴を使っている。ただ使ううちに底が破れ、布なので濡れやすいとして防水スプレーを勧める。6kgのキャバリアでは短期間で破れ、元気に走る子よりおとなしく歩く子向きとの見方。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10179457/1.1/','rakuten','242190_10179457:20210405:482b8f69:o20210331:s4'),
('plusnao-dog-boots-soft','5kg前後のトイプードル系。採寸では2号に見えたが、1号のほうが脱げにくく歩きも安定したので、このサイズで買い続けている。起毛タイプで、寒い時期も暖かそうだと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10179457/1.1/','rakuten','242190_10179457:20221127:98ed7e14:o20221106:s5'),
('plusnao-dog-boots-soft','雪国在住。足が冷えると片足を上げるしぐさが出るため使い始めた。柔らかくて履かせやすい反面、走ると脱げるのでマジックテープで補強している。散歩から戻っても肉球が冷たくなっていない点に満足。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10179457/1.1/','rakuten','242190_10179457:20220210:482b8f69:o20220110:s4'),
('plusnao-dog-boots-soft','1.8kgのチワワにボアタイプの1号。少し大きいので走ると脱げるが、普通に歩く分には問題がない。冬の散歩でも足が冷たくならず、傷みは早そうでも、この値段なら1シーズン持てば十分という考え。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10179457/1.1/','rakuten','242190_10179457:20200220:482b8f69:o20200210:s5'),
('plusnao-dog-boots-soft','サイズはぴったりで、届くのも早かった。一方、内側の布の縫い目や切れ端の始末が雑で、足裏に当たって違和感が出そうなため、手を加えてから使うつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/242190_10179457/1.1/','rakuten','242190_10179457:20211206:4fc6b29d:o20211123:s4'),
('paks-skitter-dog-socks','足腰が弱った18歳のトイプードルに、前後の足ともリピートでそろえた。XSでも大きめに感じていて、さらに小さいXXSサイズを望んでいる。価格の高さもあって、評価は星4にとどめた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/353810_10000135/1.1/','rakuten','353810_10000135:20230723:c22ef57c:o20230705:s4'),
('paks-skitter-dog-socks','老犬の柴犬のフローリング対策で、前足はS、後ろ足はXSを選んだ。床で滑りにくくなった一方、履かせるのには慣れが必要だった。耐久性はこれから見ていくという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/353810_10000135/1.1/','rakuten','353810_10000135:20230105:482b8f69:o20221225:s5'),
('paks-skitter-dog-socks','10kgのフレンチブルドッグの肉球のけがを守るために購入。サイズはぴったりだったが、噛む癖があっておとなしく履いていてくれず、少しずつ慣らしていく予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/353810_10000135/1.1/','rakuten','353810_10000135:20231013:09b100fa:o20231004:s4'),
('paks-skitter-dog-socks','足腰が弱ってきた愛犬用。デザインのかわいさと、上下に付いた滑り止めは気に入った。ところが履かせてもするっと抜けてしまい、もうひとつ下のサイズがあれば、と感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/353810_10000135/1.1/','rakuten','353810_10000135:20230915:8e69aa5b:o20230910:s4'),
('paks-skitter-dog-socks','室内で滑ることが増えた15歳・3.4kgのトイプードルにXSを購入。両面の滑り止めがあり、脱げにくく履かせやすい。値段の高さを理由に星を1つ減らしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/353810_10000135/1.1/','rakuten','353810_10000135:20231021:482b8f69:o20231015:s4')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
