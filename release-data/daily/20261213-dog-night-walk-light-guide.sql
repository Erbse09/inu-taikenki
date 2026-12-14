-- 毎日小記事（2026-12-13）：犬の夜の散歩ライト（/dog-night-walk-light-guide）
-- 変更理由：小記事「犬の夜の散歩ライトの選び方」の商品5件と、楽天市場の公開購入者レビュー25件の要約を追加する（追加のみ）。新カテゴリ dog-night-light。
-- 出典：各商品の楽天市場レビュー一覧の1ページ目。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）全行。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない（ハッシュは表示名の文字列（「さん」を含む）のsha256先頭8桁）。
-- 犬の判定：本文か見出しに犬・愛犬・わんこ・犬種名がある投稿だけ。
-- 想定追加件数：products 5 / reviews 25 / review_sources 25。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
--   出典ページが首輪の本記事(/dog-collar)と重なる Lino Ulu の光る首輪は、登録済みの投稿と二重になるため今回は入れない。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が作成。
-- 適用前後：reviews 3,188（最大ID 3238）→3,213（3263）、products 254→259、review_sources 1,593→1,618（Cloudflare接続のD1クエリでINSERTのみ）。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES
('frenchfrench-led-collar-km525g', 'French French LEDライト光る首輪 KM525G（USB充電式・35／50／70cm）', 'dog-night-light', 'https://www.amazon.co.jp/s?k=KM525G+%E7%8A%AC+LED%E3%83%A9%E3%82%A4%E3%83%88+%E5%85%89%E3%82%8B%E9%A6%96%E8%BC%AA+USB%E5%85%85%E9%9B%BB+%E7%94%9F%E6%B4%BB%E9%98%B2%E6%B0%B4&tag=100things-22', 1),
('platz-hyper-blinkers-ex', 'PLATZ ハイパーブリンカーズEX（USB充電式お散歩ライト）', 'dog-night-light', 'https://www.amazon.co.jp/s?k=PLATZ+%E3%83%8F%E3%82%A4%E3%83%91%E3%83%BC%E3%83%96%E3%83%AA%E3%83%B3%E3%82%AB%E3%83%BC%E3%82%BAEX+%E7%8A%AC+%E3%81%8A%E6%95%A3%E6%AD%A9%E3%83%A9%E3%82%A4%E3%83%88+USB%E5%85%85%E9%9B%BB&tag=100things-22', 1),
('grepo-led-pendant-light', 'grepo 光る首輪ペンダントライト（電池式・LED）', 'dog-night-light', 'https://www.amazon.co.jp/s?k=LED+%E3%83%9A%E3%83%B3%E3%83%80%E3%83%B3%E3%83%88%E3%83%A9%E3%82%A4%E3%83%88+%E7%8A%AC+%E9%A6%96%E8%BC%AA+%E9%9B%BB%E6%B1%A0%E5%BC%8F+%E9%98%B2%E6%B0%B4+%E6%95%A3%E6%AD%A9&tag=100things-22', 1),
('gracia-clip-led-light', '生活雑貨グラシア クリップLEDライト（USB Type-C充電・マグネット着脱／訳あり箱なし）', 'dog-night-light', 'https://www.amazon.co.jp/s?k=%E3%82%AF%E3%83%AA%E3%83%83%E3%83%97+LED%E3%83%A9%E3%82%A4%E3%83%88+%E3%83%9E%E3%82%B0%E3%83%8D%E3%83%83%E3%83%88+USB+Type-C+%E7%8A%AC%E3%81%AE%E6%95%A3%E6%AD%A9+%E3%83%A9%E3%83%B3%E3%83%8B%E3%83%B3%E3%82%B0%E3%83%A9%E3%82%A4%E3%83%88&tag=100things-22', 1),
('happyjoint-walk-marker-charge', 'HAPPYJOINT ウォークマーカーチャージ（充電式クリップ・マグネットライト）', 'dog-night-light', 'https://www.amazon.co.jp/s?k=%E3%82%A6%E3%82%A9%E3%83%BC%E3%82%AF%E3%83%9E%E3%83%BC%E3%82%AB%E3%83%BC%E3%83%81%E3%83%A3%E3%83%BC%E3%82%B8+%E5%85%85%E9%9B%BB%E5%BC%8F+%E3%82%AF%E3%83%AA%E3%83%83%E3%83%97%E3%83%A9%E3%82%A4%E3%83%88+%E3%83%9E%E3%82%B0%E3%83%8D%E3%83%83%E3%83%88+%E3%83%8F%E3%83%83%E3%83%94%E3%83%BC%E3%82%B8%E3%83%A7%E3%82%A4%E3%83%B3%E3%83%88&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('frenchfrench-led-collar-km525g',NULL,NULL,'long',NULL,'他社のライトをなくして買い替えた、長毛のわんこの飼い主。点滅はかなり明るく、長い毛が光をやわらげつつ車からも見えるという。短毛の子にはまぶしすぎるかもしれず、軽いぶん電池の持ちは弱いので、長く歩く大型犬向けのLは改良してほしいとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/'),
('frenchfrench-led-collar-km525g','柴犬',NULL,NULL,NULL,'柴犬にMを切らずに使っている。2本のうち1本は、子どもが犬のところへ持っていき、噛まれて壊れた。残りが気に入って買い足したところ、追加した青は充電がうまく入らず、ランプが赤と緑を繰り返すと追記している（ピンクは問題なし）。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/'),
('frenchfrench-led-collar-km525g','フレンチブルドッグ、トイプードル',NULL,NULL,'multi','フレンチブルドッグ（9.5kg）にレインボーのM、トイプードル（4.7kg）に赤のSと、2匹で使い分け。フレブルの分は約4cm切り、部品は小さなドライバーで外して、切り口を温めてから差し込んだ。15〜20分の散歩を4日しても電池は残り、犬も光を気にしていないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/'),
('frenchfrench-led-collar-km525g','トイプードル','small',NULL,NULL,'3.5kgのトイプードルには、Sを切らずにそのまま使えた。留め具は固めだったが、頭からかぶせれば外さなくて済む。暗い所でも目に入りやすく、夜の散歩の不安が減ったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/'),
('frenchfrench-led-collar-km525g','フレンチブルドッグ',NULL,NULL,NULL,'10kgのフレンチブルドッグの予備として購入。Mは切らずに使えるが、今回の品は切れる側の根元に曲がりぐせがあり、初めて15mmだけ切った。いま使っているライトより細くて軽いので、今後はこちらに替える予定とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/'),
('frenchfrench-led-collar-km525g','コーギー',NULL,NULL,NULL,'夜道に溶け込んでしまう黒いコーギー用。以前のクリップ式ライトの電池が切れそうで、部分的に光るタイプに替えた。明るすぎないのがちょうどよく、30分歩いても熱くならず、犬も気にしていないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/'),
('platz-hyper-blinkers-ex',NULL,NULL,NULL,NULL,'9月の終わりから使っていたライトが、ある日なくなっていた。散歩中に犬が何かにぶつかった拍子に外れたのかもしれない。充電すれば明るいが、1か月半ほどでまた失うのは困るので、次は別の品を探すという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/360103_10006147/1.1/'),
('platz-hyper-blinkers-ex',NULL,NULL,NULL,NULL,'ハーネスの持ち手に付けると明るく、夜の散歩が楽になった。ところが翌日の昼、雪で狭くなった道で愛犬を抱き上げた際に落としたらしく、一緒に探して見つけた。付けっぱなしにするなら、落下に気を配る必要があると感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/360103_10006147/1.1/'),
('platz-hyper-blinkers-ex',NULL,NULL,NULL,NULL,'緑を選んだ。ハーネスの首元に付けても、犬はまぶしがったり邪魔そうにしたりする様子がない。自分の首に付けて試してもまぶしくなかったので、もう1個買うつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/360103_10006147/1.1/'),
('platz-hyper-blinkers-ex',NULL,NULL,NULL,NULL,'前のライトをなくして買い直し。黄色を頼んだら、見た目はオレンジに近かったので星を1つ下げた。それでも小さくて明るく、着けやすい。1回の充電で、30〜40分の散歩に2回ほど使えているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/360103_10006147/1.1/'),
('platz-hyper-blinkers-ex',NULL,'large',NULL,NULL,'いろいろな首輪に付けられるのが便利。点滅は目がチカチカして使いにくいが、何でも口にくわえる大型犬なので、暗い日の散歩にはこの明るさが合っている、という評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/360103_10006147/1.1/'),
('grepo-led-pendant-light',NULL,NULL,NULL,NULL,'以前使っていた他社の充電式の光る首輪は、1年もたずに充電できなくなった。こちらは電池を替えられるので長く使えそうだと見ている。愛犬用と自分のバッグ用に1個ずつ使うそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/377037_10000069/1.1/'),
('grepo-led-pendant-light',NULL,NULL,NULL,NULL,'前に一緒だった犬の頃から使い続けている。横の部分が変色したり傷んだりするので消耗品と割り切っているが、充電式より電池を替える形のほうが扱いやすい、という意見。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/377037_10000069/1.1/'),
('grepo-led-pendant-light',NULL,NULL,NULL,NULL,'接触が悪いような不具合が出たものの、販売元がきちんと対応してくれた。おかげで愛犬の夜の散歩に安心して出られるようになった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/377037_10000069/1.1/'),
('grepo-led-pendant-light',NULL,NULL,NULL,NULL,'犬のハーネスに付けて散歩している。小さいわりに明るく、付いていると落ち着いて歩ける。値段を考えると十分ありがたい、という評価。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/377037_10000069/1.1/'),
('grepo-led-pendant-light',NULL,NULL,NULL,'multi','早朝と夕方の散歩用。光っていると犬たちがどこにいるか分かりやすく、歩く時間がより楽しくなったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/377037_10000069/1.1/'),
('gracia-clip-led-light',NULL,NULL,NULL,NULL,'犬の散歩用に買ったところ、とても明るかった。重さがあるので、犬には着けず自分の服に付けて使っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/366975_10000000/1.1/'),
('gracia-clip-led-light',NULL,NULL,NULL,NULL,'犬の散歩用に購入。磁石がしっかりして固定も安定している。ただ光が強すぎると感じ、明るさをもう一段階調整できるとよいと要望している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/366975_10000000/1.1/'),
('gracia-clip-led-light',NULL,NULL,NULL,NULL,'夜の散歩で犬が地面の物を口にしないか見るために、首輪に付けて口元を照らしたらうまくいった。首輪には少し重いが、そこは犬に頑張ってもらうつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/366975_10000000/1.1/'),
('gracia-clip-led-light',NULL,NULL,NULL,NULL,'磁石が強く、冬の厚い服にもしっかり付く。弱めの点灯でも明るさは足りる。散歩が平均50分ほどで、満充電から5日使えて、翌日もまだいけそうだったと具体的に書かれている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/366975_10000000/1.1/'),
('gracia-clip-led-light',NULL,NULL,NULL,NULL,'前に使った別ブランドより扱いやすく、服の好きな位置に付けられる。ダウンの裾にも付く磁力で、愛犬の目線に合わせて光らせている。1年目に落としてしまったことがあり、星を1つ減らした。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/366975_10000000/1.1/'),
('happyjoint-walk-marker-charge',NULL,NULL,NULL,NULL,'以前の丸いライトはよくずれ落ちたため、挟むこの形に替えた。ハーネスの帯に付けていて、雨の日も外れたことがないという。色を複数そろえ、緑が特に気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227569_10010925/1.1/'),
('happyjoint-walk-marker-charge',NULL,NULL,NULL,NULL,'車や自転車に犬を見つけてもらうために購入。ハーネスの厚い部分では磁石がくっつかず、付ける場所が限られるのが難点。首輪に付く形もほしいと書き、落とさないよう気を付けるつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227569_10010925/1.1/'),
('happyjoint-walk-marker-charge',NULL,NULL,NULL,NULL,'リードに挟んで散歩。しっかり光って安心な一方、犬が動くと光が目に入ってまぶしい。明るさの切り替えとType-C充電があればうれしい、という意見。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227569_10010925/1.1/'),
('happyjoint-walk-marker-charge',NULL,NULL,NULL,NULL,'前に使っていた同様の品が点かなくなり、買い直した。バッグの肩ひもに付けたり、散歩ではリードに挟んだりと使い回している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227569_10010925/1.1/')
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
('frenchfrench-led-collar-km525g','他社のライトをなくして買い替えた、長毛のわんこの飼い主。点滅はかなり明るく、長い毛が光をやわらげつつ車からも見えるという。短毛の子にはまぶしすぎるかもしれず、軽いぶん電池の持ちは弱いので、長く歩く大型犬向けのLは改良してほしいとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/','rakuten','404226_10000104:20260604:482b8f69:o20260527:s4'),
('frenchfrench-led-collar-km525g','柴犬にMを切らずに使っている。2本のうち1本は、子どもが犬のところへ持っていき、噛まれて壊れた。残りが気に入って買い足したところ、追加した青は充電がうまく入らず、ランプが赤と緑を繰り返すと追記している（ピンクは問題なし）。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/','rakuten','404226_10000104:20221217:47592b67:o20221215:s5'),
('frenchfrench-led-collar-km525g','フレンチブルドッグ（9.5kg）にレインボーのM、トイプードル（4.7kg）に赤のSと、2匹で使い分け。フレブルの分は約4cm切り、部品は小さなドライバーで外して、切り口を温めてから差し込んだ。15〜20分の散歩を4日しても電池は残り、犬も光を気にしていないそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/','rakuten','404226_10000104:20231014:9bab60bb:o20231007:s4'),
('frenchfrench-led-collar-km525g','3.5kgのトイプードルには、Sを切らずにそのまま使えた。留め具は固めだったが、頭からかぶせれば外さなくて済む。暗い所でも目に入りやすく、夜の散歩の不安が減ったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/','rakuten','404226_10000104:20230920:482b8f69:o20230905:s5'),
('frenchfrench-led-collar-km525g','10kgのフレンチブルドッグの予備として購入。Mは切らずに使えるが、今回の品は切れる側の根元に曲がりぐせがあり、初めて15mmだけ切った。いま使っているライトより細くて軽いので、今後はこちらに替える予定とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/','rakuten','404226_10000104:20221208:3c8a3780:o20221205:s4'),
('frenchfrench-led-collar-km525g','夜道に溶け込んでしまう黒いコーギー用。以前のクリップ式ライトの電池が切れそうで、部分的に光るタイプに替えた。明るすぎないのがちょうどよく、30分歩いても熱くならず、犬も気にしていないという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/404226_10000104/1.0/','rakuten','404226_10000104:20240831:758b295f:o20240826:s5'),
('platz-hyper-blinkers-ex','9月の終わりから使っていたライトが、ある日なくなっていた。散歩中に犬が何かにぶつかった拍子に外れたのかもしれない。充電すれば明るいが、1か月半ほどでまた失うのは困るので、次は別の品を探すという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/360103_10006147/1.1/','rakuten','360103_10006147:20261111:12efe123:o20260924:s4'),
('platz-hyper-blinkers-ex','ハーネスの持ち手に付けると明るく、夜の散歩が楽になった。ところが翌日の昼、雪で狭くなった道で愛犬を抱き上げた際に落としたらしく、一緒に探して見つけた。付けっぱなしにするなら、落下に気を配る必要があると感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/360103_10006147/1.1/','rakuten','360103_10006147:20260218:482b8f69:o20260205:s5'),
('platz-hyper-blinkers-ex','緑を選んだ。ハーネスの首元に付けても、犬はまぶしがったり邪魔そうにしたりする様子がない。自分の首に付けて試してもまぶしくなかったので、もう1個買うつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/360103_10006147/1.1/','rakuten','360103_10006147:20261004:b4611728:o20260923:s5'),
('platz-hyper-blinkers-ex','前のライトをなくして買い直し。黄色を頼んだら、見た目はオレンジに近かったので星を1つ下げた。それでも小さくて明るく、着けやすい。1回の充電で、30〜40分の散歩に2回ほど使えているという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/360103_10006147/1.1/','rakuten','360103_10006147:20250925:669ba8f9:o20250921:s4'),
('platz-hyper-blinkers-ex','いろいろな首輪に付けられるのが便利。点滅は目がチカチカして使いにくいが、何でも口にくわえる大型犬なので、暗い日の散歩にはこの明るさが合っている、という評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/360103_10006147/1.1/','rakuten','360103_10006147:20260923:482b8f69:o20260907:s5'),
('grepo-led-pendant-light','以前使っていた他社の充電式の光る首輪は、1年もたずに充電できなくなった。こちらは電池を替えられるので長く使えそうだと見ている。愛犬用と自分のバッグ用に1個ずつ使うそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/377037_10000069/1.1/','rakuten','377037_10000069:20251218:482b8f69:o20251211:s5'),
('grepo-led-pendant-light','前に一緒だった犬の頃から使い続けている。横の部分が変色したり傷んだりするので消耗品と割り切っているが、充電式より電池を替える形のほうが扱いやすい、という意見。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/377037_10000069/1.1/','rakuten','377037_10000069:20260820:93e328f7:o20260815:s5'),
('grepo-led-pendant-light','接触が悪いような不具合が出たものの、販売元がきちんと対応してくれた。おかげで愛犬の夜の散歩に安心して出られるようになった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/377037_10000069/1.1/','rakuten','377037_10000069:20260120:58cc0e43:o20260110:s5'),
('grepo-led-pendant-light','犬のハーネスに付けて散歩している。小さいわりに明るく、付いていると落ち着いて歩ける。値段を考えると十分ありがたい、という評価。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/377037_10000069/1.1/','rakuten','377037_10000069:20261120:482b8f69:o20261109:s5'),
('grepo-led-pendant-light','早朝と夕方の散歩用。光っていると犬たちがどこにいるか分かりやすく、歩く時間がより楽しくなったと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/377037_10000069/1.1/','rakuten','377037_10000069:20261116:6e169c36:o20261109:s5'),
('gracia-clip-led-light','犬の散歩用に買ったところ、とても明るかった。重さがあるので、犬には着けず自分の服に付けて使っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/366975_10000000/1.1/','rakuten','366975_10000000:20260110:27acfa54:o20260102:s5'),
('gracia-clip-led-light','犬の散歩用に購入。磁石がしっかりして固定も安定している。ただ光が強すぎると感じ、明るさをもう一段階調整できるとよいと要望している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/366975_10000000/1.1/','rakuten','366975_10000000:20260926:de592ff2:o20260922:s4'),
('gracia-clip-led-light','夜の散歩で犬が地面の物を口にしないか見るために、首輪に付けて口元を照らしたらうまくいった。首輪には少し重いが、そこは犬に頑張ってもらうつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/366975_10000000/1.1/','rakuten','366975_10000000:20260108:6c7edf93:o20251110:s5'),
('gracia-clip-led-light','磁石が強く、冬の厚い服にもしっかり付く。弱めの点灯でも明るさは足りる。散歩が平均50分ほどで、満充電から5日使えて、翌日もまだいけそうだったと具体的に書かれている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/366975_10000000/1.1/','rakuten','366975_10000000:20260202:482b8f69:o20260119:s5'),
('gracia-clip-led-light','前に使った別ブランドより扱いやすく、服の好きな位置に付けられる。ダウンの裾にも付く磁力で、愛犬の目線に合わせて光らせている。1年目に落としてしまったことがあり、星を1つ減らした。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/366975_10000000/1.1/','rakuten','366975_10000000:20250531:482b8f69:o20250528:s4'),
('happyjoint-walk-marker-charge','以前の丸いライトはよくずれ落ちたため、挟むこの形に替えた。ハーネスの帯に付けていて、雨の日も外れたことがないという。色を複数そろえ、緑が特に気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227569_10010925/1.1/','rakuten','227569_10010925:20260901:85229c40:o20260305:s5'),
('happyjoint-walk-marker-charge','車や自転車に犬を見つけてもらうために購入。ハーネスの厚い部分では磁石がくっつかず、付ける場所が限られるのが難点。首輪に付く形もほしいと書き、落とさないよう気を付けるつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227569_10010925/1.1/','rakuten','227569_10010925:20260125:63f34a73:o20260124:s5'),
('happyjoint-walk-marker-charge','リードに挟んで散歩。しっかり光って安心な一方、犬が動くと光が目に入ってまぶしい。明るさの切り替えとType-C充電があればうれしい、という意見。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227569_10010925/1.1/','rakuten','227569_10010925:20261007:f0c79a07:o20261003:s4'),
('happyjoint-walk-marker-charge','前に使っていた同様の品が点かなくなり、買い直した。バッグの肩ひもに付けたり、散歩ではリードに挟んだりと使い回している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/227569_10010925/1.1/','rakuten','227569_10010925:20261105:482b8f69:o20261022:s5')
)
INSERT INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary
WHERE NOT EXISTS (
  SELECT 1 FROM review_sources x
  WHERE x.source_platform=s.source_platform AND x.source_review_id=s.source_review_id
);
