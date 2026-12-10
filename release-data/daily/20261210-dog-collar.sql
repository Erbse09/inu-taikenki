-- 3日ごと本記事（2026-12-10）：犬用首輪（/dog-collar）
-- 変更理由：本記事「犬用首輪を公開口コミで比較」の商品9件と、楽天市場の公開購入者レビュー92件の要約を追加する（追加のみ）。
-- 出典：各商品の楽天市場レビュー一覧ページ1ページ目（https://review.rakuten.co.jp/item/1/<店舗ID_商品ID>/1.1/ など）。Amazonのレビューは使わない。
-- 出典ID：簡易方式（本文の指紋なし）92行すべて。形式 商品コード:投稿日:表示名ハッシュ8桁:o注文日:s星の数。表示名そのものは保存しない。
-- 想定追加件数：products 9 / reviews 92 / review_sources 92。
-- 重複回避：商品は INSERT OR IGNORE。口コミは同一商品・同一要約があれば挿入しない。review_sources は (platform, source_review_id) が一意。
-- 再確認：要約候補98行すべてを出典ページで開き直して照合（同じ取得ツールのため独立した確認ではない）。一致92行のみ収録。除外6行＝注文日の食い違い1、星の数の食い違い1、内容の要点の食い違い2、本文で犬と断定できない2。
-- 本文で犬（犬・わんちゃん・犬種名など）と読み取れない投稿、猫の投稿は最初から使っていない。
-- 原文（逐語）はどこにも保存しない。要約は生成AI（Claude）が出典ページで読めた本文から作成。

INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('truelove-neoprene-collar-tlc50121', 'TRUELOVE ネオプレン素材のソフト首輪（TLC50121・XXS〜XL）', 'dog-collar', 'https://www.amazon.co.jp/s?k=TRUELOVE+%E9%A6%96%E8%BC%AA+%E3%83%8D%E3%82%AA%E3%83%97%E3%83%AC%E3%83%B3+TLC50121&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('linoulu-led-collar-usb', 'リノウル（Lino Ulu）光る首輪 USB充電式（S／M・カットして長さ調整）', 'dog-collar', 'https://www.amazon.co.jp/s?k=%E5%85%89%E3%82%8B%E9%A6%96%E8%BC%AA+%E7%8A%AC+USB%E5%85%85%E9%9B%BB%E5%BC%8F+%E3%82%AB%E3%83%83%E3%83%88%E8%AA%BF%E6%95%B4&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('regalito-kobe-dog-choker', 'REGALITO KOBE The Dog Choker 本革チョーカー（迷子札用・S／M／L）', 'dog-collar', 'https://www.amazon.co.jp/s?k=REGALITO+KOBE+%E3%83%89%E3%83%83%E3%82%B0%E3%83%81%E3%83%A7%E3%83%BC%E3%82%AB%E3%83%BC+%E6%9C%AC%E9%9D%A9&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('ashu-pitch-collar', 'ASHU ピッチカラー（革の編み込み首輪・S／M）', 'dog-collar', 'https://www.amazon.co.jp/s?k=ASHU+%E3%83%94%E3%83%83%E3%83%81%E3%82%AB%E3%83%A9%E3%83%BC+%E9%A6%96%E8%BC%AA&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('haffman-spice-it-collar-20mm', '犬の首輪堂ハフマン Spice-it 20mm幅（クッション付き・ワンタッチバックル・日本製）', 'dog-collar', 'https://www.amazon.co.jp/s?k=%E3%83%8F%E3%83%95%E3%83%9E%E3%83%B3+%E9%A6%96%E8%BC%AA+Spice-it&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('terubell-leather-collar-heart-cross', 'てるべる 革首輪 ハート・クロス飾り（赤・黒／SS〜）', 'dog-collar', 'https://www.amazon.co.jp/s?k=%E3%81%A6%E3%82%8B%E3%81%B9%E3%82%8B+%E7%8A%AC+%E9%A6%96%E8%BC%AA+%E9%9D%A9+%E3%82%AF%E3%83%AD%E3%82%B9&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('terubell-leather-collar-otm3', 'てるべる 革首輪 OTM-3（サル革付き・2色）', 'dog-collar', 'https://www.amazon.co.jp/s?k=%E3%81%A6%E3%82%8B%E3%81%B9%E3%82%8B+%E7%8A%AC+%E9%A6%96%E8%BC%AA+%E9%9D%A9+OTM-3&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('nextenterprise-mesh-soft-collar', 'ネクストエンタープライズ メッシュのソフトパッド首輪（ワンタッチバックル・XXS〜XL）', 'dog-collar', 'https://www.amazon.co.jp/s?k=%E7%8A%AC+%E9%A6%96%E8%BC%AA+%E3%83%A1%E3%83%83%E3%82%B7%E3%83%A5+%E3%82%BD%E3%83%95%E3%83%88%E3%83%91%E3%83%83%E3%83%89+%E3%83%AF%E3%83%B3%E3%82%BF%E3%83%83%E3%83%81%E3%83%90%E3%83%83%E3%82%AF%E3%83%AB&tag=100things-22', 1);
INSERT OR IGNORE INTO products (id, name, category, affiliate_url, active) VALUES ('comfort-flex-sport-collar-halfchoke', 'コンフォートフレックス スポーツカラー（ナイロン製クッション・ハーフチョーク）', 'dog-collar', 'https://www.amazon.co.jp/s?k=%E3%82%B3%E3%83%B3%E3%83%95%E3%82%A9%E3%83%BC%E3%83%88%E3%83%95%E3%83%AC%E3%83%83%E3%82%AF%E3%82%B9+%E9%A6%96%E8%BC%AA+%E3%83%8F%E3%83%BC%E3%83%95%E3%83%81%E3%83%A7%E3%83%BC%E3%82%AF&tag=100things-22', 1);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('truelove-neoprene-collar-tlc50121','フラットコーテッドレトリーバー',NULL,NULL,'size','黒いフラットコーテッドレトリーバー（5歳・メス）にXLを選んだらぴったりだった。それまでの革の首輪は重く感じていたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/'),
('truelove-neoprene-collar-tlc50121','トイプードル',NULL,NULL,'puppy size','生後4か月・2.2kgのトイプードル。首回り約28cmに合わせてXXSを選び、大きさはちょうど良い。散歩デビューを楽しみにしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/'),
('truelove-neoprene-collar-tlc50121','ラブラドール',NULL,NULL,'size','首回り40cmのラブラドール（メス）。SとMで迷い、Mにして調整で合わせられた。バックルの着け外しが楽な点も挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/'),
('truelove-neoprene-collar-tlc50121','豆柴',NULL,NULL,'pull','1歳・9kgの豆柴（オス）は引っ張る力が強く、首への負担を少しでも減らしたくて選んだ。使ってみて満足しているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/'),
('truelove-neoprene-collar-tlc50121',NULL,'small',NULL,'puppy size negative','超小型犬の子犬用にXXSを注文。届くのは早かったが、クッションが厚くて首に対して太すぎ、使うのはあきらめた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/'),
('truelove-neoprene-collar-tlc50121',NULL,NULL,NULL,'size','愛犬の首回りは実測31cm。厚みがある分、Sに買い直してようやく合った。迷ったらワンサイズ上も候補に、と助言している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/'),
('truelove-neoprene-collar-tlc50121','トイプードル',NULL,NULL,'size','4.5kgのトイプードルにXXSがぴったり合った。ブラウンの色味も気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/'),
('truelove-neoprene-collar-tlc50121','コーギー','medium',NULL,'size','13kg前後のコーギー（中型犬）にMがぴったり。柔らかく着け外しも簡単だった。ただ、おまけのおやつは持病のある犬には与えられないので、別の品のほうがありがたいという声も添えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/'),
('truelove-neoprene-collar-tlc50121','ミニチュアシュナウザー',NULL,NULL,'size','ミニチュアシュナウザーにSがちょうど合った。柔らかく首への負担は少なそう。サイズで迷うなら大きいほうを、と勧めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/'),
('truelove-neoprene-collar-tlc50121',NULL,NULL,NULL,'multi','弟分の犬が色違いを使っているので2本目として購入。配色がかわいく、ネオプレン素材なので首にやさしいと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/'),
('truelove-neoprene-collar-tlc50121','トイプードル',NULL,NULL,'puppy','トイプードルの子犬にダブルリードを使い始めるのに合わせて、首輪も新しくした。土曜の注文が月曜には届いた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/'),
('linoulu-led-collar-usb','ポメプー',NULL,NULL,'night chew','3kgのポメプー。ハーネスから首輪に替えたら着けやすかった。ただ首まわりを気にしてかじることがあり、白は光が強くて本人がまぶしそうに見えたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb',NULL,NULL,NULL,'night','黒っぽいブリンドルの犬で、夜は姿が見えにくい。Mを少し切って使い、暗くなっても自転車や車から気づいてもらえている。耐久性はこれから見ていくとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb',NULL,NULL,NULL,'puppy multi night','新しく迎えた子犬にも使おうとSを追加。ハサミで長さを詰められるので子犬でも大きすぎず、2匹そろって光らせて散歩している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb',NULL,NULL,NULL,'multi night','犬2匹のために黄と赤のMを買い、着ているベストの色に合わせて使い分けている。充電が早く、しっかり光る点が気に入っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb','トイプードル',NULL,NULL,'night size','1歳・2.5kgのトイプードル。薄暗い夕方の散歩で人や自転車に気づいてもらうために購入した。どこで切るかの目安が示されていて、長さを合わせやすかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb','トイプードル',NULL,NULL,'size negative','トイプードルにはSでも大きく、カットして短くした。するとスイッチ部分が大きいぶん輪がゆがみ、チューブが折れ気味に。明るさは十分だが、幅の太さも気になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb','コーギー',NULL,NULL,'size night','コーギーはSだと頭を通すのがぎりぎりで、Mを買い直した。日が暮れるのが早い冬の散歩に備えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb','マルプー',NULL,NULL,'chew night','4kg弱のマルプー。首に着けると口でくわえてしまうので、カットして短くした。軽くて、離れていても居場所が分かるのが助かるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb','トイプードル',NULL,NULL,'night','4kgのトイプードルにSを少し切って使用。派手すぎるかと心配したが、夜道ではちょうど良い明るさに感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb','柴犬',NULL,NULL,'night','1歳の柴犬（メス）にMを少し切って使っている。散歩で会うほかの犬の光る首輪より明るく、充電式で扱いやすいという評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb','ダックスフンド',NULL,NULL,'night','10kgのダックスにM。嫌がらずに着けられ、夜道でも目立つ。前に買った別の光る首輪は着けにくく、使わなくなったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb','ペキニーズ',NULL,NULL,'night','約7kgのペキニーズはSを切らずにそのまま使えた。他店の品より明るく軽いと感じ、予備も買うつもりでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('linoulu-led-collar-usb',NULL,NULL,NULL,'night','以前の白く点滅するタイプは犬の目にまぶしすぎると感じていた。こちらは点灯したままにもできるので選び、発送も早かった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/'),
('regalito-kobe-dog-choker',NULL,NULL,NULL,'repeat durability negative','先住犬に続いて2本目のMを購入。差し色としてかわいい一方、使ううちに革が緩んで輪が広がってくるのが残念だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/'),
('regalito-kobe-dog-choker','ビーグル',NULL,NULL,NULL,'レモン＆ホワイトのビーグルに合わせてターコイズグリーンのMを選んだ。長さを調節できるところも良かったとしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/'),
('regalito-kobe-dog-choker','豆柴',NULL,NULL,NULL,'豆柴に茶色のMを着け、金色のメダル型の迷子札と組み合わせた。上品な首元に仕上がったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/'),
('regalito-kobe-dog-choker','トイプードル',NULL,NULL,'multi','2kgのトイプードル2匹にSを用意。前に使っていた1cm幅のチョーカーより細く、タグを付ける輪も小ぶりで気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/'),
('regalito-kobe-dog-choker','ミニチュアシュナウザー',NULL,NULL,NULL,'ミニチュアシュナウザーの女の子に黒のMを着け、首輪のほうは赤にして組み合わせている。仕上がりに満足とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/'),
('regalito-kobe-dog-choker','トイプードル',NULL,NULL,NULL,'クリーム色のトイプードルに紫のSを選び、月のモチーフの迷子札と一緒に注文した。長さを変えられるのが便利だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/'),
('regalito-kobe-dog-choker','キャバリア',NULL,NULL,'puppy','生後4か月のキャバリアに、ネームタグと一緒にMを用意した。良い品だと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/')
)
INSERT INTO reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.product_id,n.dog_breed,n.dog_size,n.coat_type,n.needs,n.summary,n.source_type,n.source_url
FROM new_reviews n
WHERE NOT EXISTS (
  SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary
);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('regalito-kobe-dog-choker',NULL,'medium',NULL,'size durability','中型犬に2本目。前回のLは余った紐が邪魔になり、1年ほどで切れてしまった。今回のMはぴったりなので、長持ちしてほしいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/'),
('regalito-kobe-dog-choker',NULL,NULL,NULL,'chew negative','2本目のSを、少し緩めに着けていたら犬にかじられて壊れた。見た目は気に入っているので、次はかじられない長さにしたいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/'),
('regalito-kobe-dog-choker','ミニチュアシュナウザー',NULL,NULL,NULL,'首輪もハーネスも嫌がる6kgのミニチュアシュナウザーが、これは着けっぱなしでも気にしていない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/'),
('regalito-kobe-dog-choker','ミニチュアシュナウザー',NULL,NULL,NULL,'ミニチュアシュナウザーにターコイズグリーンのMと金色の迷子札を合わせた。ぐっと上品に見えるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/'),
('ashu-pitch-collar',NULL,NULL,'long','multi negative','長毛の母犬に赤、息子犬に黒を購入。赤は使った初日にクリーム色の首まわりの毛へ色が移り、淡い毛色の子には要注意だと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/'),
('ashu-pitch-collar','トイプードル',NULL,NULL,NULL,'4.5kgのトイプードル（オス）に赤を新調。飾りがなく安心できる作りで、革はまだ硬いが馴染むのを待っている。3つ目と4つ目の穴の間あたりがちょうど良いという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/'),
('ashu-pitch-collar','ダックスフンド',NULL,NULL,'puppy senior multi','生後3か月の子犬と、5.7kgの先住のシニアのダックスに使っている。首輪の配色を気に入っていて、今はSの真ん中の穴で着けている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/'),
('ashu-pitch-collar','トイプードル',NULL,NULL,NULL,'4.2kgのトイプードルにSの黒。前の首輪より太めだが、作りは丁寧。使ううちにしなやかになるのを期待している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/'),
('ashu-pitch-collar','トイプードル',NULL,NULL,'size','首回り23cm・4kgのトイプードルにSの黒。首が細いので2番目の穴を使い、ベルトの余りが気になる。余りを留める輪（サル革）が付いていればよかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/'),
('ashu-pitch-collar','トイプードル',NULL,NULL,NULL,'黒のトイプードルに赤。かわいく作りもしっかりしているが、留め具まわりの金具が多くて硬いので、手でもんで柔らかくしてから使うつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/'),
('ashu-pitch-collar','ポメラニアン',NULL,NULL,'multi','4.5kgのポメラニアン（オス）に黒。革もバックルもしっかりしていて、安心して散歩できる。メスには赤を買ってお揃いにしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/'),
('ashu-pitch-collar','シュナウザー',NULL,NULL,NULL,'シュナウザーにMを購入。おしゃれでよく似合い、革がしっかりしていて長く使えそうだと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/'),
('haffman-spice-it-collar-20mm','ビーグル',NULL,NULL,'senior skin','11歳のビーグル。皮膚が弱く胴輪は使えないので首輪にしている。首のヘルニアが気がかりだったが、クッション（ショックレスパッド）で楽になったようだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/202038_10000276/1.1/'),
('haffman-spice-it-collar-20mm','ミニチュアダックスフンド',NULL,NULL,'multi pull','約5kgのミニチュアダックス3頭に使用。急に引っ張られたときの安全を考えて金属バックルを選び、6年前から使い続けている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/202038_10000276/1.1/'),
('haffman-spice-it-collar-20mm',NULL,NULL,NULL,'pull durability repeat','引っ張りの強い愛犬に5年ほど毎日使い、雨や台風の日でも傷みは気にならなかった。色違いの黄色を買い足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/202038_10000276/1.1/'),
('haffman-spice-it-collar-20mm',NULL,NULL,NULL,'puppy pull','子犬の成長に合わせて買い替えた。引っ張る犬には幅のある首輪のほうが首にやさしく、ショックレスパッドも効いていると感じている。同じ柄のリードも購入。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/202038_10000276/1.1/'),
('haffman-spice-it-collar-20mm','ジャックラッセルテリア',NULL,NULL,'durability repeat','ジャックラッセルテリアに2本目。前の首輪は6年ほど使っても傷みが少なかった。唐辛子柄が毛色によく合う。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/202038_10000276/1.1/'),
('terubell-leather-collar-heart-cross',NULL,NULL,NULL,'multi chew negative repeat','多頭飼い。デザインが気に入ってリピートしているが、ほかの犬に噛みちぎられてしまうことがある。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/'),
('terubell-leather-collar-heart-cross','トイプードル',NULL,NULL,NULL,'黒のトイプードルの1歳の誕生日に購入。革が柔らかく作りもしっかりしていて、見た目も格好いいと喜んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/'),
('terubell-leather-collar-heart-cross','チワワ',NULL,NULL,NULL,'2.5kgのチワワに赤のSS。革は硬めだが、本人はおとなしく着けていて散歩にも問題はなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/'),
('terubell-leather-collar-heart-cross','ミニチュアダックスフンド',NULL,NULL,'escape','1歳のミニチュアダックス（メス）に赤のS。前の首輪が散歩中に外れて逃げられたので、外れにくいベルト式を選んだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/'),
('terubell-leather-collar-heart-cross','トイプードル',NULL,NULL,'puppy size','生後5か月のトイプードル（オス）に黒。首回り18cmでSSがぴったりで、作りの丁寧さを評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/'),
('terubell-leather-collar-heart-cross','ミニチュアシュナウザー',NULL,NULL,'size','ミニチュアシュナウザーにS。軽くてしっかりしているが、サイズはやや小さめに感じた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/'),
('terubell-leather-collar-heart-cross','豆柴',NULL,NULL,'size','豆柴にS。デザインは気に入っているものの、幅のサイズ展開がもう少しあればよかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/'),
('terubell-leather-collar-heart-cross','トイプードル',NULL,NULL,'chew size','5.3kgのトイプードル。前にSを使ったら余った部分を噛まれたので、今回はSSにした。色は画面で見るより鮮やかだったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/'),
('terubell-leather-collar-heart-cross','チワワ',NULL,NULL,'pull','引っ張りの強い大きめのチワワの散歩用。これまでの首輪とは作りが違い、安心して使えると感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/'),
('terubell-leather-collar-otm3','柴犬',NULL,NULL,'size','13kgの柴犬にM。換毛期は少しきつめだったが、夏毛になってから穴の位置を変えて問題なく使えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/'),
('terubell-leather-collar-otm3','柴犬',NULL,NULL,'durability repeat','黒柴に赤のMを迷子札付きでリピート。3年前に買った同じ首輪が丈夫だったからだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/'),
('terubell-leather-collar-otm3','トイプードル',NULL,NULL,'size','5kgのトイプードルに水色のSL。穴は小さいほうから2番目でちょうど良かった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/'),
('terubell-leather-collar-otm3','ジャックラッセルテリア',NULL,NULL,'puppy','生後8か月のジャックラッセルテリアにSL。16歳の先住犬も同じ首輪を使ってきたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/'),
('terubell-leather-collar-otm3','柴犬',NULL,NULL,'size','10.5kgの柴犬にMを新調（1本目と2本目はMS）。迷子札に名前ではなく電話番号を2つ入れ、鑑札も一緒に付けるため穴を追加してもらった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/')
)
INSERT INTO reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.product_id,n.dog_breed,n.dog_size,n.coat_type,n.needs,n.summary,n.source_type,n.source_url
FROM new_reviews n
WHERE NOT EXISTS (
  SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary
);

WITH new_reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url) AS (
VALUES
('terubell-leather-collar-otm3','豆柴',NULL,NULL,NULL,'3歳の豆柴にMS。敏感な子でも違和感がない様子で、迷子札のかわいさにも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/'),
('terubell-leather-collar-otm3','トイプードル',NULL,NULL,'escape','1歳・5kgのトイプードル。散歩中にハーネスから抜けてしまうので、その対策にSLを購入した。フックの開け閉めがやや固いのが減点だが、安心して歩けるようになったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/'),
('terubell-leather-collar-otm3','ミニチュアダックスフンド',NULL,NULL,'senior repeat durability','15歳のミニチュアダックスにSL。4〜5回目の購入で、革の質と丈夫さを評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/'),
('terubell-leather-collar-otm3','アメリカンコッカースパニエル',NULL,NULL,'multi repeat','トイプードルが赤ちゃんのときと10歳の誕生日にも買った首輪。今回はアメリカンコッカースパニエル2頭のために赤のMを追加した。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/'),
('terubell-leather-collar-otm3','柴犬',NULL,NULL,'size','6歳の柴犬に黄色。前の首輪より軽いが、ややぽっちゃりな体型にはMがぎりぎりだったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/'),
('nextenterprise-mesh-soft-collar','ゴールデンレトリバー',NULL,NULL,'puppy size','生後4か月半・15kgのゴールデンレトリバーにM（首回り40〜45cm）。成長に合わせて買い直しやすい値段で、着け心地にも違和感はないとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('nextenterprise-mesh-soft-collar',NULL,NULL,NULL,'acclimation','ハーネスしか使ってこなかった2歳の愛犬の首輪慣らしにS。メッシュで軽く柔らかく、初めてでも嫌がらずに散歩へ出られた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('nextenterprise-mesh-soft-collar','MIX',NULL,NULL,'pull','15kgのMIX犬にMがぴったり。柔らかく、引っ張られたときの負担が軽くなったと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('nextenterprise-mesh-soft-collar','柴犬',NULL,NULL,'multi skin','白柴と黒柴を飼っていて、黒柴用に赤のMを買い足した。メッシュで肌あたりがやさしく、首をかく仕草は見られなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('nextenterprise-mesh-soft-collar','雑種','medium',NULL,'escape','祖父母の家で外飼いしている細身の中型の雑種（メス）にM。首に負担の少ないものを探していて、ゆとりはあるのに抜けない。反射材も役に立っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('nextenterprise-mesh-soft-collar','柴犬',NULL,NULL,'repeat','12kgの柴犬にSをリピート（前回は赤、今回は茶）。丈夫で使いやすいが、値上がりしていたのは残念とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('nextenterprise-mesh-soft-collar','柴犬',NULL,NULL,'skin','12.5kgの白柴の室内用にM。繊細な子でも違和感なく受け入れ、通気性と幅の広さも気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('nextenterprise-mesh-soft-collar',NULL,NULL,NULL,'senior repeat','保護した老犬にピンクのXLをリピート。柔らかく、華やかな色で見栄えも良いそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('nextenterprise-mesh-soft-collar','ビーグル',NULL,NULL,'size','10kgのビーグルにMがぴったりだった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('nextenterprise-mesh-soft-collar','柴犬',NULL,NULL,'senior','15歳の柴犬（首回り40cm）にM。革の重い首輪から替えて、柔らかく首への当たりも良くなった。やや緩いが、Sにはしないつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('nextenterprise-mesh-soft-collar','アメリカンコッカースパニエル',NULL,NULL,'size escape negative','11kgのアメリカンコッカーにSを着けたら抜けてしまった。デザインは良いが調整できる幅が狭く、もっと小さいサイズに買い直す予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('nextenterprise-mesh-soft-collar',NULL,NULL,NULL,'size','海外の知人の犬に赤のLを贈った。表記よりやや小さく感じたが、首に当たる部分は柔らかい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/'),
('comfort-flex-sport-collar-halfchoke','ニューファンドランド',NULL,NULL,'water','ニューファンドランドにL。水遊びで使いやすく、首への負担を減らしたくて選んだ。注文後すぐに届き、満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke','ダックスフンド',NULL,NULL,'multi pull','ダックス3匹の引っ張り癖を直すため、色違いのSを3本。クッションのおかげで苦しそうには見えないが、縫製は雑に感じたという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke','雑種','medium',NULL,'pull','中型の雑種（メス）にM。フルチョークから替えて首への負担は軽くなったが、引いたときの手応えは弱めに感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke','ミニチュアピンシャー',NULL,NULL,'size escape negative','2.7kgのミニピンにS。いちばん短くしても大きく見え、抜けないか心配だという。金具が食器に当たって音がすること、説明書に日本語訳がほしいことも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke','ラブラドール',NULL,NULL,'pull','5歳・32kgのラブラドールにL。長さを合わせやすく、チェーンのチョークで気になっていた喉への負担がなくなったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke','コーギー',NULL,NULL,'multi durability escape negative','コーギー2匹（オス・メス）にM。もつのは1年〜1年半ほどで、強く引くと抜けやすいため、交通量の多い道には向かないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke','ジャックラッセルテリア',NULL,NULL,'escape repeat','5kgのジャックラッセルテリア（メス）にS。これで6本目で、ハーネスから抜けてしまう子にはこれが合うという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke','柴犬',NULL,NULL,'chew escape','9kgの柴犬にM。前のものを噛まれて買い替えた。着け外しは楽だが、首を後ろに引かれると抜けることがあるので注意が必要だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke','ラブラドール',NULL,NULL,'multi size','33kgと32kgのラブラドール（首回り42cm）にM。ほかのレビューを参考に選んだら、ぴったりだった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke','シベリアンハスキー',NULL,NULL,'puppy coat','生後7か月・13kgのシベリアンハスキー（メス）にM。フルチョークで首の毛が切れていたので替えた。今はハーネスと一緒に使っている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke','秋田犬',NULL,NULL,'escape size','秋田犬にL。調節できる幅が広く、夏毛から冬毛への変化にも合わせられる。首輪が抜けやすい子には助かるとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke','ビーグル',NULL,NULL,NULL,'9kgのビーグルにS。別の首輪からの買い替えで、素材はやや硬く、クッション性は思ったより低めに感じたという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/'),
('comfort-flex-sport-collar-halfchoke',NULL,'large',NULL,'scared escape','臆病で後ずさりする大型犬に。軽くて着けやすく、首輪や胴輪を外してしまう子でも、これは抜けなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/')
)
INSERT INTO reviews(product_id,dog_breed,dog_size,coat_type,needs,summary,source_type,source_url)
SELECT n.product_id,n.dog_breed,n.dog_size,n.coat_type,n.needs,n.summary,n.source_type,n.source_url
FROM new_reviews n
WHERE NOT EXISTS (
  SELECT 1 FROM reviews r WHERE r.product_id=n.product_id AND r.summary=n.summary
);

WITH new_sources(product_id,summary,source_type,source_url,source_platform,source_review_id) AS (
VALUES
('truelove-neoprene-collar-tlc50121','黒いフラットコーテッドレトリーバー（5歳・メス）にXLを選んだらぴったりだった。それまでの革の首輪は重く感じていたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/','rakuten','378148_10000035:20260218:580261c8:o20260215:s5'),
('truelove-neoprene-collar-tlc50121','生後4か月・2.2kgのトイプードル。首回り約28cmに合わせてXXSを選び、大きさはちょうど良い。散歩デビューを楽しみにしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/','rakuten','378148_10000035:20260629:580261c8:o20260627:s5'),
('truelove-neoprene-collar-tlc50121','首回り40cmのラブラドール（メス）。SとMで迷い、Mにして調整で合わせられた。バックルの着け外しが楽な点も挙げている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/','rakuten','378148_10000035:20260421:580261c8:o20260410:s4'),
('truelove-neoprene-collar-tlc50121','1歳・9kgの豆柴（オス）は引っ張る力が強く、首への負担を少しでも減らしたくて選んだ。使ってみて満足しているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/','rakuten','378148_10000035:20251219:580261c8:o20251210:s5'),
('truelove-neoprene-collar-tlc50121','超小型犬の子犬用にXXSを注文。届くのは早かったが、クッションが厚くて首に対して太すぎ、使うのはあきらめた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/','rakuten','378148_10000035:20250123:580261c8:o20250121:s5'),
('truelove-neoprene-collar-tlc50121','愛犬の首回りは実測31cm。厚みがある分、Sに買い直してようやく合った。迷ったらワンサイズ上も候補に、と助言している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/','rakuten','378148_10000035:20251116:31a47937:o20251113:s5'),
('truelove-neoprene-collar-tlc50121','4.5kgのトイプードルにXXSがぴったり合った。ブラウンの色味も気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/','rakuten','378148_10000035:20251009:6782950d:o20251007:s5'),
('truelove-neoprene-collar-tlc50121','13kg前後のコーギー（中型犬）にMがぴったり。柔らかく着け外しも簡単だった。ただ、おまけのおやつは持病のある犬には与えられないので、別の品のほうがありがたいという声も添えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/','rakuten','378148_10000035:20210615:a038902b:o20210610:s5'),
('truelove-neoprene-collar-tlc50121','ミニチュアシュナウザーにSがちょうど合った。柔らかく首への負担は少なそう。サイズで迷うなら大きいほうを、と勧めている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/','rakuten','378148_10000035:20210419:e2e2737c:o20210415:s4'),
('truelove-neoprene-collar-tlc50121','弟分の犬が色違いを使っているので2本目として購入。配色がかわいく、ネオプレン素材なので首にやさしいと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/','rakuten','378148_10000035:20260113:d0e5cf98:o20260109:s5'),
('truelove-neoprene-collar-tlc50121','トイプードルの子犬にダブルリードを使い始めるのに合わせて、首輪も新しくした。土曜の注文が月曜には届いた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/378148_10000035/1.1/','rakuten','378148_10000035:20250407:580261c8:o20250405:s5'),
('linoulu-led-collar-usb','3kgのポメプー。ハーネスから首輪に替えたら着けやすかった。ただ首まわりを気にしてかじることがあり、白は光が強くて本人がまぶしそうに見えたという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20260909:9e8f9899:o20260831:s4'),
('linoulu-led-collar-usb','黒っぽいブリンドルの犬で、夜は姿が見えにくい。Mを少し切って使い、暗くなっても自転車や車から気づいてもらえている。耐久性はこれから見ていくとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20260428:84aaada6:o20260420:s4'),
('linoulu-led-collar-usb','新しく迎えた子犬にも使おうとSを追加。ハサミで長さを詰められるので子犬でも大きすぎず、2匹そろって光らせて散歩している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20260324:ccca0474:o20260314:s5'),
('linoulu-led-collar-usb','犬2匹のために黄と赤のMを買い、着ているベストの色に合わせて使い分けている。充電が早く、しっかり光る点が気に入っているそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20261130:d173ee58:o20261124:s5'),
('linoulu-led-collar-usb','1歳・2.5kgのトイプードル。薄暗い夕方の散歩で人や自転車に気づいてもらうために購入した。どこで切るかの目安が示されていて、長さを合わせやすかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20261029:8754c3f4:o20261010:s5'),
('linoulu-led-collar-usb','トイプードルにはSでも大きく、カットして短くした。するとスイッチ部分が大きいぶん輪がゆがみ、チューブが折れ気味に。明るさは十分だが、幅の太さも気になったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20260517:84e4a88f:o20260515:s4'),
('linoulu-led-collar-usb','コーギーはSだと頭を通すのがぎりぎりで、Mを買い直した。日が暮れるのが早い冬の散歩に備えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20261209:6a72e528:o20261204:s5'),
('linoulu-led-collar-usb','4kg弱のマルプー。首に着けると口でくわえてしまうので、カットして短くした。軽くて、離れていても居場所が分かるのが助かるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20261129:580261c8:o20261120:s5'),
('linoulu-led-collar-usb','4kgのトイプードルにSを少し切って使用。派手すぎるかと心配したが、夜道ではちょうど良い明るさに感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20261108:580261c8:o20261027:s4'),
('linoulu-led-collar-usb','1歳の柴犬（メス）にMを少し切って使っている。散歩で会うほかの犬の光る首輪より明るく、充電式で扱いやすいという評価。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20261103:580261c8:o20261015:s4'),
('linoulu-led-collar-usb','10kgのダックスにM。嫌がらずに着けられ、夜道でも目立つ。前に買った別の光る首輪は着けにくく、使わなくなったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20261030:580261c8:o20261025:s5'),
('linoulu-led-collar-usb','約7kgのペキニーズはSを切らずにそのまま使えた。他店の品より明るく軽いと感じ、予備も買うつもりでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20261016:580261c8:o20261009:s4'),
('linoulu-led-collar-usb','以前の白く点滅するタイプは犬の目にまぶしすぎると感じていた。こちらは点灯したままにもできるので選び、発送も早かった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/364844_10000605/1.1/','rakuten','364844_10000605:20261201:a6a600a7:o20261121:s5'),
('regalito-kobe-dog-choker','先住犬に続いて2本目のMを購入。差し色としてかわいい一方、使ううちに革が緩んで輪が広がってくるのが残念だという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/','rakuten','217797_10000514:20261130:00ea0b0f:o20261117:s4'),
('regalito-kobe-dog-choker','レモン＆ホワイトのビーグルに合わせてターコイズグリーンのMを選んだ。長さを調節できるところも良かったとしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/','rakuten','217797_10000514:20261130:580261c8:o20261124:s5'),
('regalito-kobe-dog-choker','豆柴に茶色のMを着け、金色のメダル型の迷子札と組み合わせた。上品な首元に仕上がったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/','rakuten','217797_10000514:20260801:6db2697b:o20260719:s5'),
('regalito-kobe-dog-choker','2kgのトイプードル2匹にSを用意。前に使っていた1cm幅のチョーカーより細く、タグを付ける輪も小ぶりで気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/','rakuten','217797_10000514:20260728:580261c8:o20260725:s5'),
('regalito-kobe-dog-choker','ミニチュアシュナウザーの女の子に黒のMを着け、首輪のほうは赤にして組み合わせている。仕上がりに満足とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/','rakuten','217797_10000514:20260605:7ead9ac3:o20260602:s5'),
('regalito-kobe-dog-choker','クリーム色のトイプードルに紫のSを選び、月のモチーフの迷子札と一緒に注文した。長さを変えられるのが便利だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/','rakuten','217797_10000514:20260404:eacbee86:o20260325:s5'),
('regalito-kobe-dog-choker','生後4か月のキャバリアに、ネームタグと一緒にMを用意した。良い品だと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/','rakuten','217797_10000514:20260126:3d25f98e:o20260115:s5')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;

WITH new_sources(product_id,summary,source_type,source_url,source_platform,source_review_id) AS (
VALUES
('regalito-kobe-dog-choker','中型犬に2本目。前回のLは余った紐が邪魔になり、1年ほどで切れてしまった。今回のMはぴったりなので、長持ちしてほしいと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/','rakuten','217797_10000514:20261121:b841e3a0:o20261026:s4'),
('regalito-kobe-dog-choker','2本目のSを、少し緩めに着けていたら犬にかじられて壊れた。見た目は気に入っているので、次はかじられない長さにしたいという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/','rakuten','217797_10000514:20260921:580261c8:o20260605:s4'),
('regalito-kobe-dog-choker','首輪もハーネスも嫌がる6kgのミニチュアシュナウザーが、これは着けっぱなしでも気にしていない。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/','rakuten','217797_10000514:20260817:580261c8:o20260716:s5'),
('regalito-kobe-dog-choker','ミニチュアシュナウザーにターコイズグリーンのMと金色の迷子札を合わせた。ぐっと上品に見えるそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/217797_10000514/1.1/','rakuten','217797_10000514:20261018:ffecd265:o20261011:s5'),
('ashu-pitch-collar','長毛の母犬に赤、息子犬に黒を購入。赤は使った初日にクリーム色の首まわりの毛へ色が移り、淡い毛色の子には要注意だと書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/','rakuten','210982_10001586:20150809:580261c8:o20150801:s4'),
('ashu-pitch-collar','4.5kgのトイプードル（オス）に赤を新調。飾りがなく安心できる作りで、革はまだ硬いが馴染むのを待っている。3つ目と4つ目の穴の間あたりがちょうど良いという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/','rakuten','210982_10001586:20141203:580261c8:o20141202:s5'),
('ashu-pitch-collar','生後3か月の子犬と、5.7kgの先住のシニアのダックスに使っている。首輪の配色を気に入っていて、今はSの真ん中の穴で着けている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/','rakuten','210982_10001586:20141128:580261c8:o20141111:s5'),
('ashu-pitch-collar','4.2kgのトイプードルにSの黒。前の首輪より太めだが、作りは丁寧。使ううちにしなやかになるのを期待している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/','rakuten','210982_10001586:20120727:580261c8:o20120725:s4'),
('ashu-pitch-collar','首回り23cm・4kgのトイプードルにSの黒。首が細いので2番目の穴を使い、ベルトの余りが気になる。余りを留める輪（サル革）が付いていればよかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/','rakuten','210982_10001586:20120427:76296572:o20120424:s4'),
('ashu-pitch-collar','黒のトイプードルに赤。かわいく作りもしっかりしているが、留め具まわりの金具が多くて硬いので、手でもんで柔らかくしてから使うつもりだそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/','rakuten','210982_10001586:20180610:580261c8:o20180531:s4'),
('ashu-pitch-collar','4.5kgのポメラニアン（オス）に黒。革もバックルもしっかりしていて、安心して散歩できる。メスには赤を買ってお揃いにしている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/','rakuten','210982_10001586:20131119:580261c8:o20131114:s5'),
('ashu-pitch-collar','シュナウザーにMを購入。おしゃれでよく似合い、革がしっかりしていて長く使えそうだと見ている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/210982_10001586/1.1/','rakuten','210982_10001586:20130402:580261c8:o20130329:s5'),
('haffman-spice-it-collar-20mm','11歳のビーグル。皮膚が弱く胴輪は使えないので首輪にしている。首のヘルニアが気がかりだったが、クッション（ショックレスパッド）で楽になったようだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/202038_10000276/1.1/','rakuten','202038_10000276:20100704:40996dc5:o20100618:s5'),
('haffman-spice-it-collar-20mm','約5kgのミニチュアダックス3頭に使用。急に引っ張られたときの安全を考えて金属バックルを選び、6年前から使い続けている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/202038_10000276/1.1/','rakuten','202038_10000276:20091109:2a2be5d6:o20091008:s5'),
('haffman-spice-it-collar-20mm','引っ張りの強い愛犬に5年ほど毎日使い、雨や台風の日でも傷みは気にならなかった。色違いの黄色を買い足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/202038_10000276/1.1/','rakuten','202038_10000276:20240924:580261c8:o20240905:s5'),
('haffman-spice-it-collar-20mm','子犬の成長に合わせて買い替えた。引っ張る犬には幅のある首輪のほうが首にやさしく、ショックレスパッドも効いていると感じている。同じ柄のリードも購入。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/202038_10000276/1.1/','rakuten','202038_10000276:20200827:580261c8:o20200812:s5'),
('haffman-spice-it-collar-20mm','ジャックラッセルテリアに2本目。前の首輪は6年ほど使っても傷みが少なかった。唐辛子柄が毛色によく合う。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/202038_10000276/1.1/','rakuten','202038_10000276:20100903:580261c8:o20100825:s5'),
('terubell-leather-collar-heart-cross','多頭飼い。デザインが気に入ってリピートしているが、ほかの犬に噛みちぎられてしまうことがある。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/','rakuten','255000_10000029:20251025:b17a5eda:o20251016:s5'),
('terubell-leather-collar-heart-cross','黒のトイプードルの1歳の誕生日に購入。革が柔らかく作りもしっかりしていて、見た目も格好いいと喜んでいる。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/','rakuten','255000_10000029:20220817:b2252ae0:o20220811:s5'),
('terubell-leather-collar-heart-cross','2.5kgのチワワに赤のSS。革は硬めだが、本人はおとなしく着けていて散歩にも問題はなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/','rakuten','255000_10000029:20140831:c95d4fed:o20140810:s5'),
('terubell-leather-collar-heart-cross','1歳のミニチュアダックス（メス）に赤のS。前の首輪が散歩中に外れて逃げられたので、外れにくいベルト式を選んだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/','rakuten','255000_10000029:20120428:580261c8:o20120427:s5'),
('terubell-leather-collar-heart-cross','生後5か月のトイプードル（オス）に黒。首回り18cmでSSがぴったりで、作りの丁寧さを評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/','rakuten','255000_10000029:20140207:ae48656f:o20140207:s5'),
('terubell-leather-collar-heart-cross','ミニチュアシュナウザーにS。軽くてしっかりしているが、サイズはやや小さめに感じた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/','rakuten','255000_10000029:20100911:580261c8:o20100908:s5'),
('terubell-leather-collar-heart-cross','豆柴にS。デザインは気に入っているものの、幅のサイズ展開がもう少しあればよかったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/','rakuten','255000_10000029:20201127:14269d79:o20201125:s5'),
('terubell-leather-collar-heart-cross','5.3kgのトイプードル。前にSを使ったら余った部分を噛まれたので、今回はSSにした。色は画面で見るより鮮やかだったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/','rakuten','255000_10000029:20140117:a4726822:o20140111:s5'),
('terubell-leather-collar-heart-cross','引っ張りの強い大きめのチワワの散歩用。これまでの首輪とは作りが違い、安心して使えると感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000029/1.1/','rakuten','255000_10000029:20110219:113a0201:o20110204:s5'),
('terubell-leather-collar-otm3','13kgの柴犬にM。換毛期は少しきつめだったが、夏毛になってから穴の位置を変えて問題なく使えている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/','rakuten','255000_10000044:20260719:580261c8:o20260320:s5'),
('terubell-leather-collar-otm3','黒柴に赤のMを迷子札付きでリピート。3年前に買った同じ首輪が丈夫だったからだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/','rakuten','255000_10000044:20261012:580261c8:o20261006:s5'),
('terubell-leather-collar-otm3','5kgのトイプードルに水色のSL。穴は小さいほうから2番目でちょうど良かった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/','rakuten','255000_10000044:20260806:1e1d5c30:o20260802:s5'),
('terubell-leather-collar-otm3','生後8か月のジャックラッセルテリアにSL。16歳の先住犬も同じ首輪を使ってきたそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/','rakuten','255000_10000044:20260117:df5bb26d:o20260109:s5'),
('terubell-leather-collar-otm3','10.5kgの柴犬にMを新調（1本目と2本目はMS）。迷子札に名前ではなく電話番号を2つ入れ、鑑札も一緒に付けるため穴を追加してもらった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/','rakuten','255000_10000044:20250210:43857064:o20250205:s5')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;

WITH new_sources(product_id,summary,source_type,source_url,source_platform,source_review_id) AS (
VALUES
('terubell-leather-collar-otm3','3歳の豆柴にMS。敏感な子でも違和感がない様子で、迷子札のかわいさにも満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/','rakuten','255000_10000044:20250905:580261c8:o20250823:s5'),
('terubell-leather-collar-otm3','1歳・5kgのトイプードル。散歩中にハーネスから抜けてしまうので、その対策にSLを購入した。フックの開け閉めがやや固いのが減点だが、安心して歩けるようになったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/','rakuten','255000_10000044:20250904:4a185732:o20250830:s4'),
('terubell-leather-collar-otm3','15歳のミニチュアダックスにSL。4〜5回目の購入で、革の質と丈夫さを評価している。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/','rakuten','255000_10000044:20250530:580261c8:o20250526:s5'),
('terubell-leather-collar-otm3','トイプードルが赤ちゃんのときと10歳の誕生日にも買った首輪。今回はアメリカンコッカースパニエル2頭のために赤のMを追加した。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/','rakuten','255000_10000044:20250106:dec99e2e:o20241116:s5'),
('terubell-leather-collar-otm3','6歳の柴犬に黄色。前の首輪より軽いが、ややぽっちゃりな体型にはMがぎりぎりだったという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/255000_10000044/1.1/','rakuten','255000_10000044:20140119:60a19c76:o20131224:s5'),
('nextenterprise-mesh-soft-collar','生後4か月半・15kgのゴールデンレトリバーにM（首回り40〜45cm）。成長に合わせて買い直しやすい値段で、着け心地にも違和感はないとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20260714:6e412bb1:o20260711:s4'),
('nextenterprise-mesh-soft-collar','ハーネスしか使ってこなかった2歳の愛犬の首輪慣らしにS。メッシュで軽く柔らかく、初めてでも嫌がらずに散歩へ出られた。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20260803:39c04e45:o20260726:s5'),
('nextenterprise-mesh-soft-collar','15kgのMIX犬にMがぴったり。柔らかく、引っ張られたときの負担が軽くなったと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20260330:f366906e:o20260325:s5'),
('nextenterprise-mesh-soft-collar','白柴と黒柴を飼っていて、黒柴用に赤のMを買い足した。メッシュで肌あたりがやさしく、首をかく仕草は見られなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20260926:dc244d4d:o20260921:s5'),
('nextenterprise-mesh-soft-collar','祖父母の家で外飼いしている細身の中型の雑種（メス）にM。首に負担の少ないものを探していて、ゆとりはあるのに抜けない。反射材も役に立っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20261110:580261c8:o20260910:s5'),
('nextenterprise-mesh-soft-collar','12kgの柴犬にSをリピート（前回は赤、今回は茶）。丈夫で使いやすいが、値上がりしていたのは残念とのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20260915:580261c8:o20260910:s5'),
('nextenterprise-mesh-soft-collar','12.5kgの白柴の室内用にM。繊細な子でも違和感なく受け入れ、通気性と幅の広さも気に入っている。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20260708:dc244d4d:o20260705:s5'),
('nextenterprise-mesh-soft-collar','保護した老犬にピンクのXLをリピート。柔らかく、華やかな色で見栄えも良いそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20260622:e7069d67:o20260604:s5'),
('nextenterprise-mesh-soft-collar','10kgのビーグルにMがぴったりだった。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20260116:839bbc9c:o20260112:s5'),
('nextenterprise-mesh-soft-collar','15歳の柴犬（首回り40cm）にM。革の重い首輪から替えて、柔らかく首への当たりも良くなった。やや緩いが、Sにはしないつもりだという。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20261208:580261c8:o20261207:s5'),
('nextenterprise-mesh-soft-collar','11kgのアメリカンコッカーにSを着けたら抜けてしまった。デザインは良いが調整できる幅が狭く、もっと小さいサイズに買い直す予定。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20261108:580261c8:o20261105:s4'),
('nextenterprise-mesh-soft-collar','海外の知人の犬に赤のLを贈った。表記よりやや小さく感じたが、首に当たる部分は柔らかい。','public_buyer_review_summary','https://review.rakuten.co.jp/item/1/410036_10000061/1.1/','rakuten','410036_10000061:20260609:fa99f7e3:o20260606:s4'),
('comfort-flex-sport-collar-halfchoke','ニューファンドランドにL。水遊びで使いやすく、首への負担を減らしたくて選んだ。注文後すぐに届き、満足している。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20250817:a3cafa56:o20250812:s5'),
('comfort-flex-sport-collar-halfchoke','ダックス3匹の引っ張り癖を直すため、色違いのSを3本。クッションのおかげで苦しそうには見えないが、縫製は雑に感じたという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20150314:4893136a:o20150303:s4'),
('comfort-flex-sport-collar-halfchoke','中型の雑種（メス）にM。フルチョークから替えて首への負担は軽くなったが、引いたときの手応えは弱めに感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20131126:a7d37c2a:o20131120:s4'),
('comfort-flex-sport-collar-halfchoke','2.7kgのミニピンにS。いちばん短くしても大きく見え、抜けないか心配だという。金具が食器に当たって音がすること、説明書に日本語訳がほしいことも書いている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20150606:9075beee:o20150602:s4'),
('comfort-flex-sport-collar-halfchoke','5歳・32kgのラブラドールにL。長さを合わせやすく、チェーンのチョークで気になっていた喉への負担がなくなったそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20150114:580261c8:o20141223:s5'),
('comfort-flex-sport-collar-halfchoke','コーギー2匹（オス・メス）にM。もつのは1年〜1年半ほどで、強く引くと抜けやすいため、交通量の多い道には向かないと感じている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20230202:43e3944d:o20230125:s4'),
('comfort-flex-sport-collar-halfchoke','5kgのジャックラッセルテリア（メス）にS。これで6本目で、ハーネスから抜けてしまう子にはこれが合うという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20210823:7aaeb15f:o20210610:s5'),
('comfort-flex-sport-collar-halfchoke','9kgの柴犬にM。前のものを噛まれて買い替えた。着け外しは楽だが、首を後ろに引かれると抜けることがあるので注意が必要だそうだ。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20200618:439d1b35:o20200320:s5'),
('comfort-flex-sport-collar-halfchoke','33kgと32kgのラブラドール（首回り42cm）にM。ほかのレビューを参考に選んだら、ぴったりだった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20201125:580261c8:o20201123:s5'),
('comfort-flex-sport-collar-halfchoke','生後7か月・13kgのシベリアンハスキー（メス）にM。フルチョークで首の毛が切れていたので替えた。今はハーネスと一緒に使っている。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20150225:580261c8:o20150217:s5'),
('comfort-flex-sport-collar-halfchoke','秋田犬にL。調節できる幅が広く、夏毛から冬毛への変化にも合わせられる。首輪が抜けやすい子には助かるとのこと。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20231125:695daa6a:o20230712:s5'),
('comfort-flex-sport-collar-halfchoke','9kgのビーグルにS。別の首輪からの買い替えで、素材はやや硬く、クッション性は思ったより低めに感じたという。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20200818:580261c8:o20200816:s5'),
('comfort-flex-sport-collar-halfchoke','臆病で後ずさりする大型犬に。軽くて着けやすく、首輪や胴輪を外してしまう子でも、これは抜けなかった。','public_buyer_review_summary','https://review.rakuten.co.jp/review/item/1/281003_10000427/1.1/','rakuten','281003_10000427:20150917:0875a5bd:o20150816:s5')
)
INSERT OR IGNORE INTO review_sources(review_id,source_type,source_url,source_platform,source_review_id)
SELECT r.id,s.source_type,s.source_url,s.source_platform,s.source_review_id
FROM new_sources s
JOIN reviews r ON r.product_id=s.product_id AND r.summary=s.summary;
