import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync,readdirSync,existsSync} from 'node:fs';
import vm from 'node:vm';

// run_worker_first の一覧（ワイルドカード対応）で、記事のURL（拡張子なし・.html付き）が両方Workerを通るか確かめる。
// Cloudflareの上限（100個）に収めるため、dog- 系の記事は "/dog-*" の1本にまとめている。
function routedToWorker(wranglerText,slug){
  const m=wranglerText.match(/"run_worker_first":\s*\[([\s\S]*?)\]/);
  if(!m)return false;
  const rules=[...m[1].matchAll(/"([^"]+)"/g)].map(x=>x[1]);
  const hit=p=>rules.some(r=>new RegExp('^'+r.split('*').map(s=>s.replace(/[.+?^${}()|[\]\\]/g,'\\$&')).join('.*')+'$').test(p));
  return hit('/'+slug)&&hit('/'+slug+'.html');
}
test('run_worker_first stays within Cloudflare limit (100) and the route matcher is not vacuous',()=>{
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  const m=wrangler.match(/"run_worker_first":\s*\[([\s\S]*?)\]/);
  assert(m,'run_worker_first list exists');
  const rules=[...m[1].matchAll(/"([^"]+)"/g)].map(x=>x[1]);
  assert(rules.length<=100,`run_worker_first has ${rules.length} rules; Cloudflare allows at most 100 (deploy fails above it)`);
  assert.equal(routedToWorker(wrangler,'dog-towel-dry-guide'),true);
  assert.equal(routedToWorker(wrangler,'about'),true);
  assert.equal(routedToWorker(wrangler,'no-such-page-xyz'),false,'matcher must reject unrouted pages');
});
test('all public inline and external scripts parse',()=>{
  for(const file of readdirSync('public')){
    if(file.endsWith('.js'))new vm.Script(readFileSync('public/'+file,'utf8'),{filename:file});
    if(file.endsWith('.html'))for(const match of readFileSync('public/'+file,'utf8').matchAll(/<script\b([^>]*)>([\s\S]*?)<\/script>/gi)){
      if(/application\/ld\+json/.test(match[1])){JSON.parse(match[2]);continue;}
      new vm.Script(match[2],{filename:file});
    }
  }
});
test('required URLs and review sections preserved',()=>{
  for(const page of ['brush-guide','brush-pin','review-search','dog-size','breed-toy-poodle']){
    const html=readFileSync('public/'+page+'.html','utf8');assert(html.includes('<h1'));assert(html.includes('https://inu-taikenki.com/'+page));
  }
  const pin=readFileSync('public/brush-pin.html','utf8');assert(pin.includes('data-db-review-browser'));assert(pin.includes('/db-review-browser.js'));
});
test('no public client downloads unpaginated full review collections',()=>{
  for(const file of readdirSync('public').filter(x=>/\.(html|js)$/.test(x))){
    const code=readFileSync('public/'+file,'utf8');assert(!/fetch\(['"]\/api\/reviews['"]\)/.test(code),file);
  }
});


test('runtime review totals are sourced from D1 instead of a fixed 750 rewrite',()=>{
  const entry=readFileSync('src/final-entry.ts','utf8');
  // The totals are read once into the cached site summary (product-profiles.ts loadSiteSummary).
  const profiles=readFileSync('src/product-profiles.ts','utf8');
  assert(entry.includes('readLiveCounts')&&entry.includes('loadSiteSummary'));
  assert(profiles.includes('COUNT(*)'));
  assert(profiles.includes('COUNT(DISTINCT category)'));
  assert(entry.includes('applyLiveCounts')&&readFileSync('src/live-counts.ts','utf8').includes('data-fixed-count'));
  assert(!entry.includes('.replaceAll("700件", "750件")'));
});


test('AdSense-facing discovery pages keep useful server-rendered fallbacks',()=>{
  const entry=readFileSync('src/final-entry.ts','utf8');
  const search=readFileSync('public/review-search.html','utf8');
  const insights=readFileSync('public/review-insights.html','utf8');
  const distribution=readFileSync('public/review-product-distribution.js','utf8');
  const about=readFileSync('public/about.html','utf8');
  assert(entry.includes('integrateReviewSearchFallback'));
  assert(entry.includes('integrateReviewInsightsFallback'));
  assert(readFileSync('src/live-counts.ts','utf8').includes('750 DOG PRODUCT EXPERIENCES'));
  assert(search.includes('各50件以上'));
  assert(!search.includes('読み込みに失敗しました'));
  assert(!search.includes('データを取得できませんでした'));
  assert(!insights.includes('データを取得できませんでした'));
  assert(!distribution.includes('体験分布を読み込めませんでした'));
  assert(!about.includes('11カテゴリ'));
  assert(!about.includes('合計550件'));
});


test('final AdSense audit fixes stay present',()=>{
  const privacy=readFileSync('public/privacy.html','utf8');
  const entry=readFileSync('src/final-entry.ts','utf8');
  const api=readFileSync('src/review-api.ts','utf8');
  const insights=readFileSync('public/review-insights.html','utf8');
  const browser=readFileSync('public/db-review-browser.js','utf8');
  const dryer=readFileSync('public/pet-dryer.html','utf8');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  const editorial=readFileSync('public/editorial-policy.html','utf8');

  assert(privacy.includes('Google AdSense'));
  assert(privacy.includes('https://adssettings.google.com/'));
  assert(privacy.includes('第三者配信事業者'));
  assert(api.includes("traitGroups"));
  assert(api.includes("COUNT(DISTINCT a.review_id)"));
  assert(api.includes("instr(r.dog_breed,'犬種不明')=0"));
  assert(insights.includes('<option value="multi">多頭</option>'));
  assert(insights.includes('<option value="skin">皮膚配慮</option>'));
  assert(!insights.includes('<option value="multi-dog">多頭</option>'));
  assert(!insights.includes('<option value="skin-sensitive">皮膚配慮</option>'));
  assert(entry.includes('integrateDogSizeFallback'));
  assert(entry.includes('integrateBreedFallback'));
  assert(entry.includes('data-static-insight-facets'));
  assert(!entry.includes('html = integrateReviewSourcePolicy(html);'));
  assert(wrangler.includes('"/breed-toy-poodle"'));
  assert(routedToWorker(wrangler,'dog-brushing-dislike'));
  assert(!browser.includes('読み込みに失敗しました'));
  assert(!browser.includes('データを取得できませんでした'));
  assert(!browser.includes('公開体験を準備中'));
  assert(!dryer.includes('データを取得できませんでした'));
  assert(editorial.includes('記事の分析件数と現在の検索件数'));

  const entryLayer=readFileSync('src/entry.ts','utf8');
  const search=readFileSync('public/review-search.html','utf8');
  assert(!entryLayer.includes('条件検索で表示する公開体験は50件です'));
  assert(!entryLayer.includes('このページ下部から犬のサイズ・毛質・条件で50件の体験を絞り込めます'));
  assert(!entryLayer.includes('各ブラシ種類ごとに50件の公開体験を整理しています'));
  assert(!entryLayer.includes('このブラシ種類では50件の公開体験を整理しています'));
  assert(entryLayer.includes('記事作成時の分析：50件'));
  assert(entryLayer.includes('その後追加された分を含む現在の収録体験'));
  assert(insights.includes("skin:'皮膚配慮'"));
  assert(insights.includes('犬種そのものの判明率ではありません'));
  assert(insights.includes('犬種欄に記載あり*'));
  // Article rows get their link text from the shared source-kind rule (site article vs outside article), not from a URL prefix check.
  assert(browser.includes("kindText(review, 'link_label')"));
  assert(search.includes("kindText(r,'link_label')"));
  assert(entry.includes('isArticleKind(articleInfo.kind) ? articleInfo.linkLabel'));

  for(const file of readdirSync('public').filter(x=>x.endsWith('.html'))){
    const html=readFileSync('public/'+file,'utf8');
    assert(!html.includes('犬の大きさから50件の体験を見る'),file);
    assert(!html.includes('このカテゴリの50件を検索'),file);
  }
});

test('ad disclosure and fixed count labels',()=>{
  for(const file of readdirSync('public').filter(x=>x.endsWith('.html'))){
    const html=readFileSync('public/'+file,'utf8');
    if(/amazon\.co\.jp|db-review-browser\.js/.test(html))assert(html.includes('data-pr-disclosure'),'PR disclosure missing '+file);
  }
  const home=readFileSync('public/index.html','utf8');
  assert(!home.includes('公開体験50件で比較'));
  const finalEntry=readFileSync('src/final-entry.ts','utf8');
  assert(!/6商品・50件の体験/.test(finalEntry));
  assert(!readFileSync('src/index.ts','utf8').includes('商品別に50件の体験を見る'));
});

test('fixed "50件" only appears as an explicit article-analysis count',()=>{
  // Phrases in the article body that clearly refer to the article's own analysis, or to the per-category minimum.
  const allowed=['50件から見えた','50件をどう読んだか','この記事で分析した50件','各50件以上','各カテゴリ50件以上','「50件」などの件数'];
  const isExplicit=(text,index)=>/記事作成時/.test(text.slice(Math.max(0,index-30),index))
    || allowed.some(phrase=>{const at=text.indexOf(phrase,Math.max(0,index-15));return at!==-1&&at<=index&&index<at+phrase.length;});
  // Static pages plus the Worker layers that inject titles, descriptions and headings.
  const files=[...readdirSync('public').filter(x=>x.endsWith('.html')).map(x=>'public/'+x),'src/final-entry.ts','src/index.ts'];
  for(const file of files){
    const text=readFileSync(file,'utf8');
    for(const m of text.matchAll(/(?<![\d,])50件/g)){
      assert(isExplicit(text,m.index),`${file}: ambiguous fixed count "${text.slice(Math.max(0,m.index-30),m.index+10).replace(/\s+/g,' ')}"`);
    }
  }
});
test('dog-harness page states honestly what its content is and keeps sources readable',()=>{
  const html=readFileSync('public/dog-harness.html','utf8');
  const entry=readFileSync('src/final-entry.ts','utf8');
  const desc=entry.match(/"\/dog-harness": "(楽天市場[^"]+)"/)?.[1]||'';
  assert(desc.includes('生成AI')&&desc.includes('運営者が使った体験ではありません'),'meta description must say it is an AI summary of public reviews');
  assert(!/実体験/.test(desc+html),'avoid presenting review summaries as first-hand experience');
  const cases=[...html.matchAll(/<div class="case">.*<\/div>/g)].map(m=>m[0]);
  assert.equal(cases.length,11);
  for(const c of cases)assert(/<p class="src">出典：<a href="https:\/\/(review\.rakuten\.co\.jp|shopping\.yahoo\.co\.jp)\//.test(c),'each case needs its source link');
  const links=[...html.slice(html.indexOf('<h2>主な確認元</h2>')).matchAll(/<li><a href="([^"]+)">/g)].map(m=>m[1]);
  assert(links.length>0&&new Set(links).size===links.length,'source links must be unique');
  assert(/<details class="src-details">/.test(html),'long source list is collapsed');
  const css=html.match(/\.source-list\{font-size:(\d+)px/);
  assert(css&&Number(css[1])>=12,'source list must be readable on phones');
});
test('pre-reapply audit: no stale category totals or unfulfilled promises in public text',()=>{
  const entry=readFileSync('src/final-entry.ts','utf8');
  assert(!entry.includes('全15カテゴリ横断'),'dog-size fallback must not hard-code an old category total');
  assert(!readFileSync('public/dog-size.html','utf8').includes('全15カテゴリ横断'));
  for(const file of readdirSync('public').filter(f=>f.endsWith('.html'))){
    assert(!readFileSync('public/'+file,'utf8').includes('公開予定'),file+': do not promise unpublished material');
  }
});

test('spec-based buying guides: canonical, one h1, official sources, PR disclosure, three Amazon search links in the existing pattern, no experience claims',()=>{
  const guides={'dog-crate-size-guide':['richell-shop.jp/c/pet/156270','irisohyama.co.jp','env.go.jp'],'dog-indoor-gate-fit-guide':['shop.petselect.co.jp/view/item/000000000016','richell-shop.jp/c/pet/058481','000000000011'],'dog-pet-sheet-cost-guide':['irisohyama.co.jp','d-unicharm.jp/item/200691.html','jp.unicharmpet.com']};
  const sitemap=readFileSync('public/sitemap.xml','utf8');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  const home=readFileSync('public/index.html','utf8');
  for(const [slug,sources] of Object.entries(guides)){
    const html=readFileSync(`public/${slug}.html`,'utf8');
    assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,slug+' h1');
    assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),slug+' canonical');
    assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),slug+' og:url');
    assert(html.includes('BreadcrumbList')&&html.includes('class="crumbs"'),slug+' breadcrumb');
    assert(html.includes('公式仕様に基づく購入ガイド'),slug+' states it is not an experience review');
    for(const s of sources)assert(html.includes(s),`${slug} missing official source ${s}`);
    // Same Amazon search-link pattern as dog-harness: tag, sponsored rel, honest label. Never a guessed /dp/ASIN link.
    const ctas=[...html.matchAll(/<a class="amazon-search-cta"[^>]*>[^<]*<\/a>/g)].map(m=>m[0]);
    assert.equal(ctas.length,3,slug+' needs exactly 3 Amazon links');
    for(const a of ctas){
      assert(/href="https:\/\/www\.amazon\.co\.jp\/s\?k=[^"]+&amp;tag=100things-22"/.test(a),slug+' search url/tag '+a);
      assert(a.includes('rel="sponsored noopener"')&&a.includes('target="_blank"'),slug+' rel/target');
      assert(a.endsWith('>Amazonでこの商品名を探す</a>'),slug+' label');
    }
    assert.equal((html.match(/amazon\.co\.jp/g)||[]).length,3,slug+' no other Amazon links');
    assert(!/amazon\.co\.jp\/(?:dp|gp)\//.test(html),slug+' no guessed ASIN links');
    assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション（Amazonアソシエイト等のアフィリエイト広告）を含みます'),slug+' PR disclosure');
    assert(!/<a [^>]*(?:richell|irisohyama|petselect|d-unicharm|unicharmpet|env\.go\.jp)[^>]*sponsored/.test(html),slug+' official links must not be marked as ads');
    assert(!/Review"|AggregateRating|"Product"|ratingValue/.test(html),slug+' must not add review/product structured data');
    assert(!/data-db-review-browser|おすすめ1位|絶対(?:安全|漏れ)/.test(html),slug);
    assert(sitemap.includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),slug+' sitemap');
    assert(routedToWorker(wrangler,slug),slug+' worker routing');
    assert(home.includes(`href="${slug}"`),slug+' homepage link');
    for(const m of html.matchAll(/<div class="tablewrap"[\s\S]*?<\/table>/g))assert(m[0].includes('<thead>')&&m[0].includes('scope="col"'),slug+' table headers');
  }
});

test('buying-guide calculations in the manuscripts hold',()=>{
  const crate=readFileSync('public/dog-crate-size-guide.html','utf8');
  assert(crate.includes('Sで6.8kg、Mで7.5kg、ATC-530で8.0kg'));
  assert.equal(5+1.8,6.8);assert.equal(5+2.5,7.5);assert.equal(5+3.0,8.0);
  const sheet=readFileSync('public/dog-pet-sheet-cost-guide.html','utf8');
  for(const [price,count,perDay,month] of [[1000,200,6,900],[1500,100,2,900],[1500,100,3,1350]])assert.equal(price/count*perDay*30,month);
  for(const needle of ['900円','1,350円','CPS-88とCSPS-88は型番が違います','112枚×4'])assert(sheet.includes(needle),needle);
});

test('dog-lead-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home',()=>{
  const slug='dog-lead-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
});

test('dog-step: canonical, one h1, PR line, every product has a tagged sponsored Amazon link, honest description, wired into sitemap/routing/home/finders',()=>{
  const slug='dog-step';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  assert(html.includes('data-db-review-browser data-category="dog-step"'),'shared product browser');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,12,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/AggregateRating|ratingValue|おすすめ1位/.test(html),'no rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  const cases=[...html.matchAll(/<div class="case">.*?<\/div>/g)];
  assert(cases.length>=10,'cases');
  for(const c of html.match(/<div class="case">[\s\S]*?<\/p><\/div>/g))assert(/<p class="src">出典：<a href="https:\/\/review\.rakuten\.co\.jp\//.test(c),'each case needs its source link');
  const entry=readFileSync('src/final-entry.ts','utf8');
  const desc=entry.match(/"\/dog-step": "(楽天市場[^"]+)"/)?.[1]||'';
  assert(desc.includes('生成AI')&&desc.includes('運営者が使った体験ではありません'),'meta description is honest');
  assert(entry.includes('"dog-step":"犬用ステップ・スロープ"'),'category label');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  for(const f of ['public/review-search.html','public/review-insights.html'])assert(readFileSync(f,'utf8').includes('<option value="dog-step">'),f);
});

test('dog-carry-bag: canonical, one h1, PR line, every product has a tagged sponsored Amazon link, honest description, wired into sitemap/routing/home/finders',()=>{
  const slug='dog-carry-bag';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  assert(html.includes('data-db-review-browser data-category="dog-carry-bag"'),'shared product browser');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,12,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/AggregateRating|ratingValue|おすすめ1位/.test(html),'no rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  const cases=[...html.matchAll(/<div class="case">.*?<\/div>/g)];
  assert(cases.length>=10,'cases');
  for(const c of html.match(/<div class="case">[\s\S]*?<\/p><\/div>/g))assert(/<p class="src">出典：<a href="https:\/\/review\.rakuten\.co\.jp\//.test(c),'each case needs its source link');
  const entry=readFileSync('src/final-entry.ts','utf8');
  const desc=entry.match(/"\/dog-carry-bag": "(楽天市場[^"]+)"/)?.[1]||'';
  assert(desc.includes('生成AI')&&desc.includes('運営者が使った体験ではありません'),'meta description is honest');
  assert(entry.includes('"dog-carry-bag":"犬用キャリーバッグ・スリング"'),'category label');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  for(const f of ['public/review-search.html','public/review-insights.html'])assert(readFileSync(f,'utf8').includes('<option value="dog-carry-bag">'),f);
});

test('dog-drive-box: canonical, one h1, PR line, every product has a tagged sponsored Amazon link, honest description, wired into sitemap/routing/home/finders',()=>{
  const slug='dog-drive-box';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  assert(html.includes('data-db-review-browser data-category="dog-drive"'),'shared product browser');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,9,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/AggregateRating|ratingValue|おすすめ1位/.test(html),'no rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  const cases=html.match(/<div class="case">[\s\S]*?<\/p><\/div>/g)||[];
  assert(cases.length>=10,'cases');
  for(const c of cases)assert(/<p class="src">出典：<a href="https:\/\/review\.rakuten\.co\.jp\//.test(c),'each case needs its source link');
  const entry=readFileSync('src/final-entry.ts','utf8');
  const desc=entry.match(/"\/dog-drive-box": "(楽天市場[^"]+)"/)?.[1]||'';
  assert(desc.includes('生成AI')&&desc.includes('運営者が使った体験ではありません'),'meta description is honest');
  assert(entry.includes('"dog-drive":"犬用ドライブボックス・シート"'),'category label');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  for(const f of ['public/review-search.html','public/review-insights.html'])assert(readFileSync(f,'utf8').includes('<option value="dog-drive">'),f);
});

test('dog-carry-bag: canonical, one h1, PR line, every product has a tagged sponsored Amazon link, honest description, wired into sitemap/routing/home/finders',()=>{
  const slug='dog-carry-bag';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  assert(html.includes('data-db-review-browser data-category="dog-carry-bag"'),'shared product browser');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,12,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/AggregateRating|ratingValue|おすすめ1位/.test(html),'no rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  const cases=[...html.matchAll(/<div class="case">.*?<\/div>/g)];
  assert(cases.length>=10,'cases');
  for(const c of html.match(/<div class="case">[\s\S]*?<\/p><\/div>/g))assert(/<p class="src">出典：<a href="https:\/\/review\.rakuten\.co\.jp\//.test(c),'each case needs its source link');
  const entry=readFileSync('src/final-entry.ts','utf8');
  const desc=entry.match(/"\/dog-carry-bag": "(楽天市場[^"]+)"/)?.[1]||'';
  assert(desc.includes('生成AI')&&desc.includes('運営者が使った体験ではありません'),'meta description is honest');
  assert(entry.includes('"dog-carry-bag":"犬用キャリーバッグ・スリング"'),'category label');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  for(const f of ['public/review-search.html','public/review-insights.html'])assert(readFileSync(f,'utf8').includes('<option value="dog-carry-bag">'),f);
});

test('dog-toilet-tray: canonical, one h1, PR line, every product has a tagged sponsored Amazon link, honest description, wired into sitemap/routing/home/finders',()=>{
  const slug='dog-toilet-tray';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  assert(html.includes('data-db-review-browser data-category="dog-toilet-tray"'),'shared product browser');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,11,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/AggregateRating|ratingValue|おすすめ1位/.test(html),'no rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  const cases=html.match(/<div class="case">[\s\S]*?<\/p><\/div>/g)||[];
  assert(cases.length>=10,'cases');
  for(const c of cases)assert(/<p class="src">出典：<a href="https:\/\/review\.rakuten\.co\.jp\//.test(c),'each case needs its source link');
  const entry=readFileSync('src/final-entry.ts','utf8');
  const desc=entry.match(/"\/dog-toilet-tray": "(楽天市場[^"]+)"/)?.[1]||'';
  assert(desc.includes('生成AI')&&desc.includes('運営者が使った体験ではありません'),'meta description is honest');
  assert(entry.includes('"dog-toilet-tray":"犬用トイレトレー"'),'category label');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  for(const f of ['public/review-search.html','public/review-insights.html'])assert(readFileSync(f,'utf8').includes('<option value="dog-toilet-tray">'),f);
});

test('dog-collar: canonical, one h1, PR line, every product has a tagged sponsored Amazon link, honest description, wired into sitemap/routing/home/finders',()=>{
  const slug='dog-collar';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  assert(html.includes('data-db-review-browser data-category="dog-collar"'),'shared product browser');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,9,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/AggregateRating|ratingValue|おすすめ1位/.test(html),'no rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  const cases=html.match(/<div class="case">[\s\S]*?<\/p><\/div>/g)||[];
  assert(cases.length>=10,'cases');
  assert(!/dog-id-tag-guide/.test(html),'no link to a page that is not on develop yet');
  for(const c of cases)assert(/<p class="src">出典：<a href="https:\/\/review\.rakuten\.co\.jp\//.test(c),'each case needs its source link');
  const entry=readFileSync('src/final-entry.ts','utf8');
  const desc=entry.match(/"\/dog-collar": "(楽天市場[^"]+)"/)?.[1]||'';
  assert(desc.includes('生成AI')&&desc.includes('運営者が使った体験ではありません'),'meta description is honest');
  assert(entry.includes('"dog-collar":"犬用首輪"'),'category label');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing (covered by "/dog-*")');
  assert(!wrangler.includes('"/dog-collar'),'no per-article run_worker_first entry (the /dog-* rule covers it)');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  for(const f of ['public/review-search.html','public/review-insights.html'])assert(readFileSync(f,'utf8').includes('<option value="dog-collar">'),f);
});

test('dog-circle: canonical, one h1, PR line, every product has a tagged sponsored Amazon link, honest description, wired into sitemap/routing/home/finders',()=>{
  const slug='dog-circle';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  assert(html.includes('data-db-review-browser data-category="dog-circle"'),'shared product browser');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,10,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/AggregateRating|ratingValue|おすすめ1位/.test(html),'no rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/dog-collar/.test(html.split('<main>')[0]),'head is not left over from the template');
  const cases=html.match(/<div class="case">[\s\S]*?<\/p><\/div>/g)||[];
  assert(cases.length>=10,'cases');
  for(const c of cases)assert(/<p class="src">出典：<a href="https:\/\/review\.rakuten\.co\.jp\//.test(c),'each case needs its source link');
  for(const href of ['/dog-crate-size-guide','/dog-indoor-gate-fit-guide','/dog-toilet-tray','/dog-pet-sheet-cost-guide','/dog-water-dispenser-guide','/dog-floor-slip-guide'])assert(existsSync(`public${href}.html`),`linked page exists: ${href}`);
  const entry=readFileSync('src/final-entry.ts','utf8');
  const desc=entry.match(/"\/dog-circle": "(楽天市場[^"]+)"/)?.[1]||'';
  assert(desc.includes('生成AI')&&desc.includes('運営者が使った体験ではありません'),'meta description is honest');
  assert(entry.includes('"dog-circle":"犬用サークル・ケージ"'),'category label');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing (covered by "/dog-*")');
  assert(!wrangler.includes('"/dog-circle'),'no per-article run_worker_first entry (the /dog-* rule covers it)');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  for(const f of ['public/review-search.html','public/review-insights.html'])assert(readFileSync(f,'utf8').includes('<option value="dog-circle">'),f);
});

test('dog-pet-sheet: canonical, one h1, PR line, every product has a tagged sponsored Amazon link, honest description, wired into sitemap/routing/home/finders',()=>{
  const slug='dog-pet-sheet';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  assert(html.includes('data-db-review-browser data-category="dog-pet-sheet"'),'shared product browser');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,8,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/AggregateRating|ratingValue|おすすめ1位/.test(html),'no rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/dog-circle|サークル・ケージ/.test(html.split('<main>')[0]),'head is not left over from the template');
  const cases=html.match(/<div class="case">[\s\S]*?<\/p><\/div>/g)||[];
  assert(cases.length>=10,'cases');
  for(const c of cases)assert(/<p class="src">出典：<a href="https:\/\/review\.rakuten\.co\.jp\//.test(c),'each case needs its source link');
  for(const href of ['/dog-pet-sheet-cost-guide','/dog-toilet-tray','/dog-manner-wear-guide','/dog-circle'])assert(existsSync(`public${href}.html`),`linked page exists: ${href}`);
  const entry=readFileSync('src/final-entry.ts','utf8');
  const desc=entry.match(/"\/dog-pet-sheet": "(楽天市場[^"]+)"/)?.[1]||'';
  assert(desc.includes('生成AI')&&desc.includes('運営者が使った体験ではありません'),'meta description is honest');
  assert(entry.includes('"dog-pet-sheet":"犬用ペットシーツ"'),'category label');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing (covered by "/dog-*")');
  assert(!wrangler.includes('"/dog-pet-sheet'),'no per-article run_worker_first entry (the /dog-* rule covers it)');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  for(const f of ['public/review-search.html','public/review-insights.html'])assert(readFileSync(f,'utf8').includes('<option value="dog-pet-sheet">'),f);
});

test('dog-crate: canonical, one h1, PR line, every product has a tagged sponsored Amazon link, honest description, wired into sitemap/routing/home/finders',()=>{
  const slug='dog-crate';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  assert(html.includes('data-db-review-browser data-category="dog-crate"'),'shared product browser');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,10,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/AggregateRating|ratingValue|おすすめ1位/.test(html),'no rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/dog-pet-sheet|ペットシーツ/.test(html),'nothing left over from the template');
  const cases=html.match(/<div class="case">[\s\S]*?<\/p><\/div>/g)||[];
  assert(cases.length>=10,'cases');
  for(const c of cases)assert(/<p class="src">出典：<a href="https:\/\/review\.rakuten\.co\.jp\//.test(c),'each case needs its source link');
  for(const href of ['/dog-crate-size-guide','/dog-carry-bag','/dog-drive-box','/dog-circle'])assert(existsSync(`public${href}.html`),`linked page exists: ${href}`);
  const entry=readFileSync('src/final-entry.ts','utf8');
  const desc=entry.match(/"\/dog-crate": "(楽天市場[^"]+)"/)?.[1]||'';
  assert(desc.includes('生成AI')&&desc.includes('運営者が使った体験ではありません'),'meta description is honest');
  assert(entry.includes('"dog-crate":"犬用クレート"'),'category label');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing (covered by "/dog-*")');
  assert(!wrangler.includes('"/dog-crate'),'no per-article run_worker_first entry (the /dog-* rule covers it)');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  for(const f of ['public/review-search.html','public/review-insights.html'])assert(readFileSync(f,'utf8').includes('<option value="dog-crate">'),f);
});

test('dog-slow-feeder-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-slow-feeder-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-slow-feeder">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-slow-feeder":"早食い防止フードボウル"'),'category label');
});

test('dog-floor-slip-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-floor-slip-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-floor-slip">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-floor-slip":"床の滑り止め"'),'category label');
});

test('dog-toy-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home',()=>{
  const slug='dog-toy-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
});

test('dog-winter-wear-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home',()=>{
  const slug='dog-winter-wear-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert.equal((html.match(/class="rv"/g)||[]).length,16,'16 review summaries');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
});

test('dog-paw-care-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-paw-care-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html.replace(/治療の代わりにはなりません|診断・治療を目的/g,'')),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-paw-care">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-paw-care":"犬の肉球ケア"'),'category label');
});

test('dog-shoes-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-shoes-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,4,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-shoes">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-shoes":"犬の靴・靴下"'),'category label');
});

test('dog-water-dispenser-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-water-dispenser-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-waterer">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-waterer":"犬の給水器"'),'category label');
});

test('dog-winter-bed-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-winter-bed-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,5,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-winter-bed">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-winter-bed":"冬の寝床・あったかベッド"'),'category label');
});

test('dog-manner-wear-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-manner-wear-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,4,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-manner-wear">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-manner-wear":"犬のマナーベルト・マナーパンツ"'),'category label');
});

test('dog-elizabeth-collar-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-elizabeth-collar-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,4,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-elizabeth-collar">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-elizabeth-collar":"犬のエリザベスカラー・術後服"'),'category label');
});

test('dog-towel-dry-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-towel-dry-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-towel">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-towel":"犬の吸水タオル"'),'category label');
});

test('dog-walk-manner-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-walk-manner-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html.replace(/治療の代わりにはなりません|診断・治療を目的/g,'')),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-walk-manner">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-walk-manner":"散歩のマナー用品"'),'category label');
});

test('dog-raincoat-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-raincoat-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-raincoat">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-raincoat":"犬のレインコート"'),'category label');
});

test('dog-id-tag-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-id-tag-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,4,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-id-tag">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-id-tag":"犬の迷子札・ネームタグ"'),'category label');
});

test('dog-pet-cart-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-pet-cart-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,4,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず安全|効果が保証/.test(html),'no medical or safety guarantee claims');
  assert((html.match(/<div class="rv">/g)||[]).length===22,'22 review summaries');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing (covered by "/dog-*")');
  assert(!wrangler.includes('"/dog-pet-cart'),'no per-article run_worker_first entry');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-pet-cart">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-pet-cart":"犬のペットカート"'),'category label');
});

test('dog-food-bowl-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-food-bowl-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,5,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-food-bowl">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-food-bowl":"犬のフードボウル・食器台"'),'category label');
});

test('dog-night-walk-light-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-night-walk-light-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,5,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-night-light">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-night-light":"犬の夜の散歩ライト"'),'category label');
});

test('dog-nosework-mat-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-nosework-mat-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-nosework">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-nosework":"ノーズワークマット"'),'category label');
});
for(const [slug,category,label] of [['dog-body-wipes-guide','dog-body-wipes','犬の体拭きシート'],['dog-dry-shampoo-guide','dog-dry-shampoo','水のいらないシャンプー']]){
  test(`${slug}: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder`,()=>{
    const html=readFileSync(`public/${slug}.html`,'utf8');
    assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
    assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
    assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
    assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
    const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
    assert.equal(amazon.length,3,'one Amazon link per product');
    for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
    assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
    assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
    assert(!/実体験/.test(html),'review summaries are not first-hand experience');
    assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
    assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
    assert(routedToWorker(readFileSync('wrangler.jsonc','utf8'),slug),'worker routing');
    assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
    assert(readFileSync('public/review-search.html','utf8').includes(`<option value="${category}">`),'finder option');
    assert(readFileSync('src/final-entry.ts','utf8').includes(`"${category}":"${label}"`),'category label');
  });
}

test('dog-water-bottle-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-water-bottle-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-water-bottle">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-water-bottle":"犬の携帯給水ボトル"'),'category label');
});

test('dog-eye-care-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-eye-care-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-eye-care">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-eye-care":"犬の目もとケアローション"'),'category label');
});

test('dog-pill-treat-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-pill-treat-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-pill-treat">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-pill-treat":"犬の投薬補助おやつ"'),'category label');
});

test('dog-food-stocker-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-food-stocker-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,3,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証/.test(html),'no medical efficacy claims');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-food-stocker">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-food-stocker":"犬のフードストッカー（保存容器）"'),'category label');
});

test('dog-muzzle-guide: canonical, one h1, PR line, every Amazon link tagged and sponsored, wired into sitemap/routing/home/finder',()=>{
  const slug='dog-muzzle-guide';
  const html=readFileSync(`public/${slug}.html`,'utf8');
  assert.equal((html.match(/<h1[\s>]/g)||[]).length,1,'h1');
  assert(html.includes(`<link rel="canonical" href="https://inu-taikenki.com/${slug}">`),'canonical');
  assert(html.includes(`<meta property="og:url" content="https://inu-taikenki.com/${slug}">`),'og:url');
  assert(html.includes('data-pr-disclosure')&&html.includes('プロモーション'),'PR line');
  const amazon=[...html.matchAll(/<a [^>]*href="(https:\/\/www\.amazon\.co\.jp\/[^"]+)"[^>]*>/g)];
  assert.equal(amazon.length,4,'one Amazon link per product');
  for(const m of amazon){assert(m[1].includes('tag=100things-22'),'affiliate tag');assert(/rel="sponsored noopener"/.test(m[0]),'rel sponsored');}
  assert.equal((html.match(/<div class="rv">/g)||[]).length,23,'23 review summaries');
  assert(!/data-db-review-browser|AggregateRating|ratingValue|おすすめ1位/.test(html),'no review browser / rating schema / ranking claims');
  assert(!/amazon\.co\.jp\/product-reviews/.test(html),'no Amazon review source');
  assert(!/実体験/.test(html),'review summaries are not first-hand experience');
  assert(!/治る|治療できる|必ず|効果が保証|安全に使えます/.test(html),'no medical efficacy or safety guarantees');
  assert(readFileSync('public/sitemap.xml','utf8').includes(`<loc>https://inu-taikenki.com/${slug}</loc>`),'sitemap');
  const wrangler=readFileSync('wrangler.jsonc','utf8');
  assert(routedToWorker(wrangler,slug),'worker routing');
  assert(readFileSync('public/index.html','utf8').includes(`href="${slug}"`),'homepage link');
  assert(readFileSync('public/review-search.html','utf8').includes('<option value="dog-muzzle">'),'finder option');
  assert(readFileSync('src/final-entry.ts','utf8').includes('"dog-muzzle":"犬用マズル（口輪）"'),'category label');
});
