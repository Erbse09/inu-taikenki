# 犬体験記：AIエージェント作業ルール

詳しい運用手順は [DEVELOPMENT.md](DEVELOPMENT.md) を参照。以下は必ず守る。

## 0. AI秘書室｜Notion CONTROL ROOMの読み書き（2026-10-23追加、2026-12整理）

Notionの入口は次の3つ。
- 正本：[犬体験記 CONTROL ROOM](https://app.notion.com/p/3e9664b9cf278164ad29ca3f75d39c2f)（先頭の「📍 現在地｜AI共通ステータス」）。非公開ページ。
- 運用詳細：[AI秘書室｜共通引き継ぎルール](https://app.notion.com/p/401664b9cf27814a9c26cae05d83383d)
- ChatGPT向け：[00｜ChatGPT引き継ぎ用まとめ](https://app.notion.com/p/3fb664b9cf2781879c6efc798e14e4da)（やさしい日本語の要約）。AdSense対策の作業では関連するNotionページも更新する。

### 作業開始時

- CONTROL ROOM先頭の現在地を**最初に読む**。続けて、GitHubの最新main・develop・作業ブランチ・PR・CI・Preview状態と照合し、必要ならPreview・本番も確認してから作業する。
- ユーザーが「犬体験記の続き」と言ったときも、旧チャットの記憶だけで判断せず、この順（現在地→GitHub→必要ならPreview・本番）で状況を照合する。

### 作業中・作業終了時

- 重要な作業の完了ごと（milestone）と作業終了時に記録する。終了時だけにまとめて書かない。
- 現在地欄は**同じ欄を上書き**する。新しい現在地を増やさない。長い日報は書かない。
- 残す項目（日時はJST）：最終確認／最終更新したAI（最後の作業AI）／最終更新時刻／今の担当／目的／完了／未完了／ブランチと最新コミットSHA／PR番号とURL／GitHub Actionsの実行URLと結果／Preview／D1の保全と作業前後の件数／本番D1を書き換えたか／本番サイトを公開・変更したか／テスト結果と確認方法（検証した根拠）／未解決の問題・質問・ブロッカー／運営者の承認が必要な事項（ユーザー承認待ち・確認事項）／次の作業（次の1手）／ChatGPTに重点確認してほしい箇所。
- 「完了」「未実施」「推測」「承認待ち」を分けて書く。実ログ・実URL・読み取り結果で確認できたことだけを「完了」とする。
- 履歴は消さず、日付つきで追記する。ただし「現在の状態」「最終更新したAI」「最終更新時刻」など最新情報の欄は必ず更新し、古い情報を最新として残さない。

### 確認と注意

- Notionに書いたら、ページを再取得して保存を確認する。読めない・書けない・保存に失敗したときは、その事実を報告し、「引き継ぎ更新済み」「Notion更新済み」と言わない。
- APIトークン・Secrets・その他の認証情報は、Notionを含むどこにも書き込まない。
- これは**通知やAI同士の自動通信ではない**。毎作業ごとの読み書きルールである。CONTROL ROOMの更新は、mainへのマージ・本番公開・本番D1変更の承認にならない。以下の安全規則を優先する。

## ブランチ

- 作業は必ず最新の `develop` を基準にする（`git fetch origin develop` → `origin/develop` から作業ブランチを作成）。
- `main` へ直接push・mergeしない。`main` 向けPR（develop→mainの公開PRなど）は、通常作業では作らない。ユーザーが公開を明示的に指示したときだけ、[DEVELOPMENT.md](DEVELOPMENT.md) の「一括公開」の手順で作る。
- 変更は作業ブランチにcommit/pushし、`develop` 向けPRを作成する。`develop` へも直接pushしない。

## 禁止事項

- 本番D1への書き込み、migration、`seed.sql` の実行は禁止。
  - `npm run db:migrate:remote`、`npm run db:seed:remote`、`wrangler d1 execute --remote`、`wrangler d1 migrations apply --remote` を使わない。
- 本番公開（`npm run deploy`、`wrangler deploy`、mainへのマージ）はユーザーが明示的に指示した場合のみ行う。

### 例外：毎日記事の定期タスク（2026-11-24 運営者が明示的に承認）

運営者が2026-11-24のチャットで明示的に承認した。次の2つの定期タスクに**限り**、既存本番D1 `inu-taikenki`（ID `a7339570-f395-48fd-8757-b5259a505560`）への**追加（INSERT）だけ**を許可する。他のAI・作業には適用しない。

- 対象：「犬体験記｜毎日小記事」「犬体験記｜3日ごと本記事」。
- 使える手段：Cloudflare接続（MCP）のD1クエリのみ。上の `wrangler ... --remote` 系コマンドは引き続き禁止。
- 使えるSQL：商品・口コミ・出典（`products` / `reviews` / `review_sources`）へのINSERTだけ。UPDATE・DELETE・DROP・REPLACE・ALTER・CREATE、`seed.sql`、migrationの一括実行は禁止。既存行に触れない。
- 重複防止：商品は `INSERT OR IGNORE`。口コミは同一商品・同一要約が既にないことを確認してから入れる。出典は `review_sources` に識別情報を登録する。
- 書く前後に、各テーブルの件数と最大IDを記録する。増加分が予定どおりでなければ、それ以上書かずに止めてNotion CONTROL ROOMへ報告する。
- 口コミは実在する公開投稿を確認できたものだけ。原文は写さず言い換える。確認できないものは入れない（数合わせ禁止）。
- 1日の追加は小記事の合計で口コミ60件まで、本記事で口コミ200件まで。
- この例外に含まれないもの：mainへのマージ、デプロイ（`npm run deploy` / `wrangler deploy`）、本番サイトの公開。記事のHTMLは通常どおり `develop` 向けPRにする。
- 運営者はいつでもこの例外を取り消せる。取り消されたら定期タスクを止め、この節を削除する。

## テスト

作業ブランチで変更後は以下を実行し、結果をPRに記載する。

```sh
npm ci
npm run check
npm run test:preview
npm test
```

- `npm run preview:check` は `develop` ブランチ専用（作業ブランチでは「Use develop」で止まるのが正常）。developへ取り込んだ後、または公開前の確認（DEVELOPMENT.md「公開前の確認」）で実行する。
