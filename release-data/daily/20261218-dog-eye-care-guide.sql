-- 毎日小記事（2026-12-18）：犬の目もとケアローションの選び方（/dog-eye-care-guide）
-- 変更理由：小記事の商品3件と、楽天市場の公開購入者レビュー18件の要約を追加する（追加のみ）。新カテゴリ dog-eye-care。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁）。
-- 犬の判定：本文に犬・愛犬・ワンコ・老犬・犬種名などがある投稿だけ。猫・種類の記載なしの投稿は使わない。
-- 想定追加件数：products 3 / reviews 18 / review_sources 18。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。
-- 注意：楽天のレビューは全件に「さらに表示」があり、展開後の続きは取得ツールで読めない。表示された本文が文として完結している投稿だけを要約した（運営者の判断は未決）。
-- 適用済み（2026-12-18・Cloudflare接続のD1クエリでINSERTのみ）：reviews 3,470（最大ID 3520）→3,488（3538）、products 289→292、review_sources 1,875→1,893。ID3520以下の要約の合計文字数209,214は前後一致。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('moremotto-fumuskin-water', 'フムスキンウォーター 120ml（犬用 目もと・顔まわりのケアローション）', 'dog-eye-care', 'https://www.amazon.co.jp/s?k=%E3%83%95%E3%83%A0%E3%82%B9%E3%82%AD%E3%83%B3%E3%82%A6%E3%82%A9%E3%83%BC%E3%82%BF%E3%83%BC+%E7%8A%AC+120ml&tag=100things-22', 1),
('lanatule-eye-lotion', 'LaNatule（ラナチュレ）アイローション 100ml', 'dog-eye-care', 'https://www.amazon.co.jp/s?k=LaNatule+%E3%82%A2%E3%82%A4%E3%83%AD%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3+%E7%8A%AC+100ml&tag=100things-22', 1),
('atpet-fucology-namida-care', 'アトペット フコロジー ナミダケア（31mL／80mL）', 'dog-eye-care', 'https://www.amazon.co.jp/s?k=%E3%82%A2%E3%83%88%E3%83%9A%E3%83%83%E3%83%88+%E3%83%95%E3%82%B3%E3%83%AD%E3%82%B8%E3%83%BC+%E3%83%8A%E3%83%9F%E3%83%80%E3%82%B1%E3%82%A2&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('moremotto-fumuskin-water','チワワ',NULL,NULL,NULL,'1歳のクリーム色のチワワに。ほかの品をいくつか試したあと、投稿の多さを見て選んだ。使い始めた日から目もとの汚れが少しずつ取れたと飼い主は感じていて、値段は高いが続ける考え。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000000/1.1/'),
('moremotto-fumuskin-water','ビションフリーゼ',NULL,NULL,NULL,'ビションフリーゼ用に、繰り返し使えるコットンと一緒に購入。届いてまだ数日なので、目もとがどう変わるかはこれから見ていくところ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000000/1.1/'),
('moremotto-fumuskin-water','ヨークシャーテリア',NULL,NULL,NULL,'1歳のヨークシャーテリアは口と目のまわりが汚れやすい。毎日拭くために2本目を買った。においは気にならず、犬も嫌がらずに拭かせてくれるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000000/1.1/'),
('moremotto-fumuskin-water','ビションフリーゼ',NULL,NULL,NULL,'涙やけの気になるビションフリーゼのために注文。使い始めたばかりで、合っているかはまだ判断できない段階。安くはないので結果が出てほしい、と書き添えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000000/1.1/'),
('moremotto-fumuskin-water','ポメラニアン',NULL,NULL,NULL,'白に近い毛色のポメラニアンで、涙のあとが目立っていた。値段で迷っていたが、きょうだい犬の家で使っていると聞いて注文。高い品なので、1回10プッシュを守って大事に使っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000000/1.1/'),
('moremotto-fumuskin-water','チワワ',NULL,NULL,'senior','心臓病とアレルギーがあり、シャンプーをしにくい14歳のチワワ。ごはんのたびに顔まわりと胸の長い毛をこれで拭いていて、この子には欠かせない品になっている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410147_10000000/1.1/'),
('lanatule-eye-lotion',NULL,NULL,NULL,NULL,'白い犬の目もとが気になって購入。香りがない一方で、犬は顔のまわりに触られること自体を嫌がる。それでも毎日の手入れとして続けている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000091/1.1/'),
('lanatule-eye-lotion','ミックス',NULL,NULL,'puppy','生後3か月半ほどの、短い毛のクリーム色のミックスの子犬。前に使った拭き取り用品では物足りず、こちらを1日2回に。1週間前後で色が目立たなくなったと飼い主は感じ、次も買うつもり。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000091/1.1/'),
('lanatule-eye-lotion','チワワ',NULL,NULL,NULL,'いくつも試している途中の、チワワの家から。この品も使い始めたばかりで変化はまだ読めず、まずは1本を使い切ってから判断するという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000091/1.1/'),
('lanatule-eye-lotion','トイプードル',NULL,NULL,NULL,'トイプードルの目もと用に買って、汚れの拭き取りやすさが気に入った。理由はそれだけの、短い一件。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000091/1.1/'),
('lanatule-eye-lotion','トイプードル',NULL,NULL,NULL,'アプリコット色のトイプードルで、目の下の色づきが目立つ。使ってみてにおいは弱まった。色のほうは変わっている途中で、すっきりするにはまだ時間がいりそうとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000091/1.1/'),
('lanatule-eye-lotion','ペキニーズ',NULL,NULL,NULL,'ペキニーズの目のまわりは、涙で納豆に似たにおいがしていた。ほかの品では拭いてもすぐ戻ったのに、これは長く気にならないと感じている。1回の量が少なくて済む点も評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/394896_10000091/1.1/'),
('atpet-fucology-namida-care',NULL,NULL,NULL,NULL,'犬の目もとに使用中。変化はゆっくりだという印象で、不満は量と値段にある。31mLはすぐ空になるので、価格を見直してほしいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/209332_10009772/1.1/'),
('atpet-fucology-namida-care',NULL,NULL,NULL,NULL,'ほかの品とは使った感じがまるで違い、犬のほうも喜んでつけさせてくれる。いまはこれ一本、という声。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/209332_10009772/1.1/'),
('atpet-fucology-namida-care',NULL,NULL,NULL,NULL,'涙のあとに悩んで見つけた一本。起きてすぐの目やに拭きに向いていて、しみる様子がないからか、犬はおとなしく拭かせてくれるという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/209332_10009772/1.1/'),
('atpet-fucology-namida-care',NULL,NULL,NULL,NULL,'SNSで知って、目を気にしている愛犬に購入。前ほどひどくはないものの、拭いてもすぐ汚れる状態で、書いた時点では変化を感じていない。1か月後に期待、との途中報告。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/209332_10009772/1.1/'),
('atpet-fucology-namida-care','トイプードル',NULL,NULL,NULL,'レッドのトイプードル。涙が多く目の下が黒く固まっていて、毎日拭いても落ちず、取ろうとすると痛そうにしていた。使い始めてから黒い部分がなくなり、今は朝晩の目やに拭きできれいを保っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/209332_10009772/1.1/'),
('atpet-fucology-namida-care',NULL,NULL,NULL,NULL,'見た目はほとんど水。1週間ほど使ったところで、愛犬の目の下の色が引いてきたように見えて驚いたという。再購入のつもりでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/209332_10009772/1.1/')
)
INSERT INTO reviews (product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.* FROM new_reviews n
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary);

WITH s(product_id,summary,source_review_id) AS (
VALUES
('moremotto-fumuskin-water','1歳のクリーム色のチワワに。ほかの品をいくつか試したあと、投稿の多さを見て選んだ。使い始めた日から目もとの汚れが少しずつ取れたと飼い主は感じていて、値段は高いが続ける考え。','410147_10000000:20260515:482b8f69:o20260510:s5'),
('moremotto-fumuskin-water','ビションフリーゼ用に、繰り返し使えるコットンと一緒に購入。届いてまだ数日なので、目もとがどう変わるかはこれから見ていくところ。','410147_10000000:20260414:583ebd47:o20260405:s4'),
('moremotto-fumuskin-water','1歳のヨークシャーテリアは口と目のまわりが汚れやすい。毎日拭くために2本目を買った。においは気にならず、犬も嫌がらずに拭かせてくれるそうだ。','410147_10000000:20251219:ac070ede:o20251218:s5'),
('moremotto-fumuskin-water','涙やけの気になるビションフリーゼのために注文。使い始めたばかりで、合っているかはまだ判断できない段階。安くはないので結果が出てほしい、と書き添えている。','410147_10000000:20261106:646d37ad:o20261104:s4'),
('moremotto-fumuskin-water','白に近い毛色のポメラニアンで、涙のあとが目立っていた。値段で迷っていたが、きょうだい犬の家で使っていると聞いて注文。高い品なので、1回10プッシュを守って大事に使っている。','410147_10000000:20260124:1e81c64f:o20260121:s5'),
('moremotto-fumuskin-water','心臓病とアレルギーがあり、シャンプーをしにくい14歳のチワワ。ごはんのたびに顔まわりと胸の長い毛をこれで拭いていて、この子には欠かせない品になっている。','410147_10000000:20261127:2887085e:o20261119:s5'),
('lanatule-eye-lotion','白い犬の目もとが気になって購入。香りがない一方で、犬は顔のまわりに触られること自体を嫌がる。それでも毎日の手入れとして続けている。','394896_10000091:20261124:c6a04e83:o20261110:s5'),
('lanatule-eye-lotion','生後3か月半ほどの、短い毛のクリーム色のミックスの子犬。前に使った拭き取り用品では物足りず、こちらを1日2回に。1週間前後で色が目立たなくなったと飼い主は感じ、次も買うつもり。','394896_10000091:20260519:482b8f69:o20260506:s5'),
('lanatule-eye-lotion','いくつも試している途中の、チワワの家から。この品も使い始めたばかりで変化はまだ読めず、まずは1本を使い切ってから判断するという。','394896_10000091:20260923:ecba7735:o20260910:s4'),
('lanatule-eye-lotion','トイプードルの目もと用に買って、汚れの拭き取りやすさが気に入った。理由はそれだけの、短い一件。','394896_10000091:20261024:91291705:o20261005:s5'),
('lanatule-eye-lotion','アプリコット色のトイプードルで、目の下の色づきが目立つ。使ってみてにおいは弱まった。色のほうは変わっている途中で、すっきりするにはまだ時間がいりそうとのこと。','394896_10000091:20260407:7fd2424b:o20260401:s4'),
('lanatule-eye-lotion','ペキニーズの目のまわりは、涙で納豆に似たにおいがしていた。ほかの品では拭いてもすぐ戻ったのに、これは長く気にならないと感じている。1回の量が少なくて済む点も評価。','394896_10000091:20260303:482b8f69:o20260220:s5'),
('atpet-fucology-namida-care','犬の目もとに使用中。変化はゆっくりだという印象で、不満は量と値段にある。31mLはすぐ空になるので、価格を見直してほしいと書いている。','209332_10009772:20250130:482b8f69:o20250125:s4'),
('atpet-fucology-namida-care','ほかの品とは使った感じがまるで違い、犬のほうも喜んでつけさせてくれる。いまはこれ一本、という声。','209332_10009772:20250201:2678af88:o20250127:s5'),
('atpet-fucology-namida-care','涙のあとに悩んで見つけた一本。起きてすぐの目やに拭きに向いていて、しみる様子がないからか、犬はおとなしく拭かせてくれるという。','209332_10009772:20230724:3a76b3b2:o20230712:s5'),
('atpet-fucology-namida-care','SNSで知って、目を気にしている愛犬に購入。前ほどひどくはないものの、拭いてもすぐ汚れる状態で、書いた時点では変化を感じていない。1か月後に期待、との途中報告。','209332_10009772:20240309:482b8f69:o20240222:s4'),
('atpet-fucology-namida-care','レッドのトイプードル。涙が多く目の下が黒く固まっていて、毎日拭いても落ちず、取ろうとすると痛そうにしていた。使い始めてから黒い部分がなくなり、今は朝晩の目やに拭きできれいを保っているそうだ。','209332_10009772:20250829:482b8f69:o20250807:s5'),
('atpet-fucology-namida-care','見た目はほとんど水。1週間ほど使ったところで、愛犬の目の下の色が引いてきたように見えて驚いたという。再購入のつもりでいる。','209332_10009772:20231105:482b8f69:o20231025:s4')
)
INSERT INTO review_sources (review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,r.source_type,r.source_url,'rakuten',s.source_review_id FROM s JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (SELECT 1 FROM review_sources x WHERE x.source_platform='rakuten' AND x.source_review_id=s.source_review_id);
