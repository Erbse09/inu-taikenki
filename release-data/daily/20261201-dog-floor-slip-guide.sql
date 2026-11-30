-- 毎日小記事（2026-12-01）：犬の床の滑り止め（/dog-floor-slip-guide）
-- 変更理由：小記事「犬の床の滑り止めの選び方」の商品3件と、楽天市場の公開購入者レビュー17件の要約を追加する（追加のみ）。
-- 出典：各商品の楽天市場レビュー一覧ページ1ページ目。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）17行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない。
-- 想定追加件数：products 3 / reviews 17 / review_sources 17。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：登録候補18件すべて（100%）を別の取得で開き直して照合。星の数が一致しなかった1行（ピタットDX・2023/04/17）は除外し、17行が一致。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が出典ページで読めた本文から作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('sanko-okidake-tile-mat-25-20', 'サンコー N.おくだけタイルマット 25×25cm 20枚組（撥水・吸着）', 'dog-floor-slip', 'https://www.amazon.co.jp/s?k=%E3%82%B5%E3%83%B3%E3%82%B3%E3%83%BC+%E3%81%8A%E3%81%8F%E3%81%A0%E3%81%91%E5%90%B8%E7%9D%80+%E3%82%BF%E3%82%A4%E3%83%AB%E3%83%9E%E3%83%83%E3%83%88+25%C3%9725+%E7%8A%AC+%E6%BB%91%E3%82%8A%E6%AD%A2%E3%82%81&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('pitatto-dx-anti-slip-coat-500ml', 'ピタットDX 犬用 滑り止めコーティング 500mL（コテバケ付き）', 'dog-floor-slip', 'https://www.amazon.co.jp/s?k=%E3%83%94%E3%82%BF%E3%83%83%E3%83%88+DX+%E6%BB%91%E3%82%8A%E6%AD%A2%E3%82%81+%E3%83%9A%E3%83%83%E3%83%88+500mL&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('popomi-pet-roll-mat', 'popomi ペットロールマット（PVC・防水・滑り止め）', 'dog-floor-slip', 'https://www.amazon.co.jp/s?k=popomi+%E3%83%9A%E3%83%83%E3%83%88%E3%83%AD%E3%83%BC%E3%83%AB%E3%83%9E%E3%83%83%E3%83%88+%E9%98%B2%E6%B0%B4+%E6%BB%91%E3%82%8A%E6%AD%A2%E3%82%81&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('sanko-okidake-tile-mat-25-20','トイプードル',NULL,NULL,'slip washable','トリミング先の台から落ちる事故のあと、後ろ足に麻痺が残って足が開きやすくなったトイプードルのために購入。滑りにくく、洗えて、薄くてつまずかない点を評価している。今はゆっくりリハビリ中で、もう少し歩けるようになったら買い足して、歩ける範囲を広げたいと考えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/'),
('sanko-okidake-tile-mat-25-20','豆柴',NULL,NULL,'toilet sizing','トイレシートでまだ確実に排泄できない豆柴の家で、タイルマットの下に薄い吸収シートを敷いて使っている。他店で買った30cm角のマットと比べて25cm角だと確認せずに選んだが、支障はなかった。2色を組み合わせて貼り、見た目も気に入っている。1列分足りないのと、汚れた部分だけ洗って入れ替えたいのとで、もう1セット買い足す予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/'),
('sanko-okidake-tile-mat-25-20',NULL,NULL,NULL,'senior durability','17歳の老犬のため、ラグのない床の全面に敷き詰めている。何年も洗濯しながら使っても床にしっかり張り付いたままで、足腰が弱った愛犬が歩いて過ごせているという。一方で汚れは洗濯では落ちにくく、数枚ずつ処分して買い足している。部屋の好みから、グレー系の色もほしかったとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/'),
('sanko-okidake-tile-mat-25-20','パグ',NULL,NULL,'multi washable','パグ2匹を飼う人の投稿。以前使っていたクッションフロアは尿を拭き取りやすいが、こちらは気軽に洗える点がよく、見た目もきれいだと感じた。ただ、一度に洗濯機へ入れたところ少しよれたため、長くは使えないかもしれないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/'),
('sanko-okidake-tile-mat-25-20',NULL,NULL,NULL,'puppy toilet','トイレトレーニング中の幼犬のために買った例。色が落ち着いていて吸着もよい一方、色によってか、サイズに1mmほどのずれを感じた。幼犬が1枚ずつはがしてくわえてくるので、5〜6枚はがされて満足するのを待ち、そのたびに貼り直している。20枚では少し足りず、30枚入りがあればよかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/'),
('sanko-okidake-tile-mat-25-20',NULL,NULL,NULL,'slip peeling','玄関でよく滑って転ぶ犬のために18枚を敷いた。裏の滑り止めのおかげで、犬が走ってもずれない。ただ2枚ほどがよくふくらみ、はがれるほどではないため、通るたびに踏んで抑えている。値段が安いのでそんなものだと受け止めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/'),
('pitatto-dx-anti-slip-coat-500ml',NULL,NULL,NULL,'senior','老犬がフローリングを歩けるようにと購入。以前はジョイントマットやカーペットを敷いていたが、それでも滑って歩けなくなっていた。塗る頃には犬が立ち上がれない状態になり、塗った床を歩いたのは人間だけなので、犬への効果は確かめられていない。人間には引っかかる感じがあるものの、犬の踏ん張りは効きそうで、もっと早く買えばよかったと振り返っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/276161_10000011/1.1/'),
('pitatto-dx-anti-slip-coat-500ml','ハスキー',NULL,NULL,'puppy multi joint','股関節への負担を減らしたくて、ハスキーの仔犬の家で使った例。家具を動かして3回ほど重ね塗りし、2頭で激しく遊んでも滑る様子が減った。カーペットよりは滑るが、普通のフローリングよりは滑りにくいという印象。注意点として、塗った当日にその部屋で過ごした仔犬の目が腫れ、約1週間下痢が続いたと書き、塗ったあとは2〜3日あけたほうが安心だと助言している（原因が塗料かどうかは、投稿からは分からない）。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/276161_10000011/1.1/'),
('pitatto-dx-anti-slip-coat-500ml',NULL,NULL,NULL,'puppy','子犬を迎えるために、リビングと廊下に塗った。まったく滑らないが、最初の2〜3日は歩くとペタペタした感触があった。掃除ロボットの吸い込みは以前より落ち、椅子も滑らなくなるので人間側は少し不便になる。つやは約2か月で消えてきたため、塗り直す予定。塗りむらも気になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/276161_10000011/1.1/'),
('pitatto-dx-anti-slip-coat-500ml',NULL,NULL,NULL,'slip','犬が滑って足を痛めたあとの再発防止に使った例。止まると肉球がキュッと鳴るほどグリップが効き、モップも滑らなくなって、人間は歩きにくくなったが、見た目を変えずに対策できて満足している。容器の表示は10畳分でも、約3分の1で18畳を塗れた。約30分で乾いたものの犬の足跡が点々と残り、薄く塗った所にはむらが出たので、たっぷり塗るのがよいと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/276161_10000011/1.1/'),
('pitatto-dx-anti-slip-coat-500ml','チワワ',NULL,NULL,'slip','引っ越し後にチワワとうさぎがフローリングで滑りまくり、けがを心配して購入。水性で塗りやすく、コテバケを洗えば何度も使える。塗りたては驚くほど滑らなかったが、約1か月でだんだん滑り出し、2か月で塗り直した。ほぼ無臭で乾きが早く、仕上がりはつやが出てピカピカになる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/276161_10000011/1.1/'),
('popomi-pet-roll-mat','ダックス',NULL,NULL,'senior','足が開いて歩きにくくなっていた18歳のダックスの家で使った。広がらずに普通に歩けるようになり、元気も出てきたという。厚さ0.8cmでも足裏の感触がよく、粗相をしてもジョイントマットのように下へ広がらないので掃除が楽。もっと早く替えればよかったという感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/'),
('popomi-pet-roll-mat',NULL,NULL,NULL,'chew','元気に走り回っても滑る様子はない一方で、犬が端をかじって少し欠けてしまった。甘噛みが落ち着くまでは、様子を見ながら使うつもりだという。使ったのは110×300cm・厚さ1.5cmのタイプ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/'),
('popomi-pet-roll-mat','トイプードル',NULL,NULL,'puppy multi','トイプードルのパピー2匹を迎えるために購入。500cmのものを2枚でリビングのほとんどを覆えた。カットはカッターよりハサミが使いやすかった。色が白に近く、あまり暖かくないので冬の対策に悩んでいる。それでも買ってよかったと評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/'),
('popomi-pet-roll-mat','フラットコーテッドレトリーバー','large',NULL,'multi durability','大型のフラットコーテッドレトリーバーを複数飼う人の2回目の購入。部屋で激しく遊ぶ犬の股関節を守るために使い、滑らずグリップが強い。一方で、爪が刺さって穴があき、掘られ続けると表面が破れて粉々になるのが買い替えの理由。継ぎ目は、養生用の仮止めテープが最もトラブルが少なかったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/'),
('popomi-pet-roll-mat',NULL,NULL,NULL,'senior','老犬の滑り止めに購入。以前のマットより足触りがよく、滑らず、ハサミで簡単に切れる点は気に入っている。残念だったのは、ベージュを選んだのに思ったより白く、汚れが目立ちそうな点で、星は3。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/'),
('popomi-pet-roll-mat',NULL,NULL,NULL,'slip','タイル状のマットでは、犬が走り回るとずれて困っていたため、継ぎ目のないロールタイプに替えた。厚さ1.5cmのものを3mと5mで購入。継ぎ目がなく広く見え、裏面の目盛りのおかげで一人でもカットできた。少し足りなかったので、3mをもう1本買い足す予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/')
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
('sanko-okidake-tile-mat-25-20','トリミング先の台から落ちる事故のあと、後ろ足に麻痺が残って足が開きやすくなったトイプードルのために購入。滑りにくく、洗えて、薄くてつまずかない点を評価している。今はゆっくりリハビリ中で、もう少し歩けるようになったら買い足して、歩ける範囲を広げたいと考えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/','rakuten','205461_10000081:20211107:0bd5c7f3:o20211001:s5'),
('sanko-okidake-tile-mat-25-20','トイレシートでまだ確実に排泄できない豆柴の家で、タイルマットの下に薄い吸収シートを敷いて使っている。他店で買った30cm角のマットと比べて25cm角だと確認せずに選んだが、支障はなかった。2色を組み合わせて貼り、見た目も気に入っている。1列分足りないのと、汚れた部分だけ洗って入れ替えたいのとで、もう1セット買い足す予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/','rakuten','205461_10000081:20220908:ae2377b3:o20220904:s5'),
('sanko-okidake-tile-mat-25-20','17歳の老犬のため、ラグのない床の全面に敷き詰めている。何年も洗濯しながら使っても床にしっかり張り付いたままで、足腰が弱った愛犬が歩いて過ごせているという。一方で汚れは洗濯では落ちにくく、数枚ずつ処分して買い足している。部屋の好みから、グレー系の色もほしかったとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/','rakuten','205461_10000081:20211114:482b8f69:o20211105:s5'),
('sanko-okidake-tile-mat-25-20','パグ2匹を飼う人の投稿。以前使っていたクッションフロアは尿を拭き取りやすいが、こちらは気軽に洗える点がよく、見た目もきれいだと感じた。ただ、一度に洗濯機へ入れたところ少しよれたため、長くは使えないかもしれないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/','rakuten','205461_10000081:20180115:0173924f:o20171225:s5'),
('sanko-okidake-tile-mat-25-20','トイレトレーニング中の幼犬のために買った例。色が落ち着いていて吸着もよい一方、色によってか、サイズに1mmほどのずれを感じた。幼犬が1枚ずつはがしてくわえてくるので、5〜6枚はがされて満足するのを待ち、そのたびに貼り直している。20枚では少し足りず、30枚入りがあればよかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/','rakuten','205461_10000081:20101007:482b8f69:o20101003:s4'),
('sanko-okidake-tile-mat-25-20','玄関でよく滑って転ぶ犬のために18枚を敷いた。裏の滑り止めのおかげで、犬が走ってもずれない。ただ2枚ほどがよくふくらみ、はがれるほどではないため、通るたびに踏んで抑えている。値段が安いのでそんなものだと受け止めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/205461_10000081/1.1/','rakuten','205461_10000081:20191130:482b8f69:o20191114:s4'),
('pitatto-dx-anti-slip-coat-500ml','老犬がフローリングを歩けるようにと購入。以前はジョイントマットやカーペットを敷いていたが、それでも滑って歩けなくなっていた。塗る頃には犬が立ち上がれない状態になり、塗った床を歩いたのは人間だけなので、犬への効果は確かめられていない。人間には引っかかる感じがあるものの、犬の踏ん張りは効きそうで、もっと早く買えばよかったと振り返っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/276161_10000011/1.1/','rakuten','276161_10000011:20241219:482b8f69:o20240315:s4'),
('pitatto-dx-anti-slip-coat-500ml','股関節への負担を減らしたくて、ハスキーの仔犬の家で使った例。家具を動かして3回ほど重ね塗りし、2頭で激しく遊んでも滑る様子が減った。カーペットよりは滑るが、普通のフローリングよりは滑りにくいという印象。注意点として、塗った当日にその部屋で過ごした仔犬の目が腫れ、約1週間下痢が続いたと書き、塗ったあとは2〜3日あけたほうが安心だと助言している（原因が塗料かどうかは、投稿からは分からない）。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/276161_10000011/1.1/','rakuten','276161_10000011:20210807:7c8a179a:o20210724:s4'),
('pitatto-dx-anti-slip-coat-500ml','子犬を迎えるために、リビングと廊下に塗った。まったく滑らないが、最初の2〜3日は歩くとペタペタした感触があった。掃除ロボットの吸い込みは以前より落ち、椅子も滑らなくなるので人間側は少し不便になる。つやは約2か月で消えてきたため、塗り直す予定。塗りむらも気になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/276161_10000011/1.1/','rakuten','276161_10000011:20130823:482b8f69:o20130710:s4'),
('pitatto-dx-anti-slip-coat-500ml','犬が滑って足を痛めたあとの再発防止に使った例。止まると肉球がキュッと鳴るほどグリップが効き、モップも滑らなくなって、人間は歩きにくくなったが、見た目を変えずに対策できて満足している。容器の表示は10畳分でも、約3分の1で18畳を塗れた。約30分で乾いたものの犬の足跡が点々と残り、薄く塗った所にはむらが出たので、たっぷり塗るのがよいと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/276161_10000011/1.1/','rakuten','276161_10000011:20230601:4c2618f8:o20230528:s5'),
('pitatto-dx-anti-slip-coat-500ml','引っ越し後にチワワとうさぎがフローリングで滑りまくり、けがを心配して購入。水性で塗りやすく、コテバケを洗えば何度も使える。塗りたては驚くほど滑らなかったが、約1か月でだんだん滑り出し、2か月で塗り直した。ほぼ無臭で乾きが早く、仕上がりはつやが出てピカピカになる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/276161_10000011/1.1/','rakuten','276161_10000011:20130108:482b8f69:o20121017:s4'),
('popomi-pet-roll-mat','足が開いて歩きにくくなっていた18歳のダックスの家で使った。広がらずに普通に歩けるようになり、元気も出てきたという。厚さ0.8cmでも足裏の感触がよく、粗相をしてもジョイントマットのように下へ広がらないので掃除が楽。もっと早く替えればよかったという感想。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/','rakuten','426143_10000142:20260130:482b8f69:o20260125:s5'),
('popomi-pet-roll-mat','元気に走り回っても滑る様子はない一方で、犬が端をかじって少し欠けてしまった。甘噛みが落ち着くまでは、様子を見ながら使うつもりだという。使ったのは110×300cm・厚さ1.5cmのタイプ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/','rakuten','426143_10000142:20261021:482b8f69:o20261015:s4'),
('popomi-pet-roll-mat','トイプードルのパピー2匹を迎えるために購入。500cmのものを2枚でリビングのほとんどを覆えた。カットはカッターよりハサミが使いやすかった。色が白に近く、あまり暖かくないので冬の対策に悩んでいる。それでも買ってよかったと評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/','rakuten','426143_10000142:20250416:482b8f69:o20250405:s4'),
('popomi-pet-roll-mat','大型のフラットコーテッドレトリーバーを複数飼う人の2回目の購入。部屋で激しく遊ぶ犬の股関節を守るために使い、滑らずグリップが強い。一方で、爪が刺さって穴があき、掘られ続けると表面が破れて粉々になるのが買い替えの理由。継ぎ目は、養生用の仮止めテープが最もトラブルが少なかったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/','rakuten','426143_10000142:20250603:1f2c9e8f:o20250515:s5'),
('popomi-pet-roll-mat','老犬の滑り止めに購入。以前のマットより足触りがよく、滑らず、ハサミで簡単に切れる点は気に入っている。残念だったのは、ベージュを選んだのに思ったより白く、汚れが目立ちそうな点で、星は3。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/','rakuten','426143_10000142:20251023:af6a73a8:o20251020:s3'),
('popomi-pet-roll-mat','タイル状のマットでは、犬が走り回るとずれて困っていたため、継ぎ目のないロールタイプに替えた。厚さ1.5cmのものを3mと5mで購入。継ぎ目がなく広く見え、裏面の目盛りのおかげで一人でもカットできた。少し足りなかったので、3mをもう1本買い足す予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/426143_10000142/1.1/','rakuten','426143_10000142:20250307:9d481a39:o20250304:s4')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
