# AGENTS.md

このファイルは、このリポジトリ（mtqg-vscode）で作業するAI（Claude Code・Codexなど）が常に踏まえるべき前提を示す。Claude Codeは`CLAUDE.md`からこのファイルを取り込み、Claude Codeだけの配線は`CLAUDE.md`に書く。Codexだけの配線は、下の「Codexで作業するとき」に書く。

**AIは任意。** このリポジトリの開発は、人間だけでもできる。AI用のファイル（`AGENTS.md`・`CLAUDE.md`・`.claude/`・`.codex/`・`.agents/`）は、AIを使うときだけ効く。必ず通す検査は、AIのフックではなくCI（`.github/workflows/`）に置く。AIの拡張は`.devcontainer/devcontainer.json`に入れず、使う人が手元のVS Codeの設定（`dev.containers.defaultExtensions`）で入れる。

## 作業を始めるとき

1. **`mtqg context`を読む。** このリポジトリの今の状態・開いているtodo・決まり事（rule）が出る。Claude Code・Codexでは、セッションの開始時にmtqgのフックが出す（Codexはフックを信頼したときだけ。下の「Codexで作業するとき」）
2. **これからする作業に当たるルールファイルを読む**（下の「参照すべきファイル」）。Claude Codeは`.claude/rules/`を起動時にすべて読む。**Codexなど`.claude/rules/`を自動で読まないAIは、作業の前に、当たるファイルを自分で開いて読む**

## mtqg-vscodeとは

mtqg（**(m)emo & rules・(t)odo・(q)a & bugs・(g)lossary** を`.mtqg/journal.jsonl`に追記するCLIツール、`github.com/amisonnet8/mtqg`）を、人間が作業の流れの中で使うためのVSCode拡張。**記録作成のアシストと、状態・過程の表示に絞る**（mtqg設計§11.4）。

mtqg本体はGo製・CLIのみ。データの解釈・書き込みはすべてmtqg本体のCLIに任せ、この拡張は`--json`で呼び出す入口の1つに徹する（`.claude/rules/mtqg-cli.md`）。TypeScript・Node.jsのコードはこのリポジトリだけに置き、mtqg本体には持ち込まない。

## 参照すべきファイル

ルールの本文は`.claude/rules/`にある（Claude Codeが自動で読む場所だが、どのAIにも共通のルール）。**Claude Codeは`.claude/rules/`を起動時にすべて読む。Codexなど自動で読まないAIは、作業の前に、下の一覧のうち、これからする作業に当たるファイル（「〜のときに読む」とあるもの）を自分で開いて読む。** ルールの中の「Claude Code」は、このリポジトリで作業するAIと読み替える。ただし、`.claude/settings.json`・Claude Codeのフック・`Edit`・`Write`・`AskUserQuestion`など、Claude Codeの道具そのものの話はClaude Codeだけに当てはまる（Codexでの対応は「Codexで作業するとき」）。

- **`docs/design/`** — **今の設計**の記録（日本語）。経緯は、前のやり方に戻すと同じ問題がまた起きるものだけを書き、それ以外は`.mtqg/`に記録する（`.claude/rules/documentation.md`）。`vscode-extension.md`にmtqg設計§11.4の写しと、この拡張固有の未決事項がある
- **`.claude/rules/mtqg-usage.md`** — mtqgの使い方（記録者、種類の使い分け、こまめに記録する）。**このリポジトリに`PLAN.md`は無い。`mtqg context`が現状・今後を知るための一次情報**
- **`.claude/rules/qsoku-usage.md`** — qsokuの使い方（`qsokufile`の名前の一覧、呼び方、書式、`//`、シェル連携）。**ビルド・テストは`npx tsc`・`node --test`などを直接打たず、ここの名前で実行する**
- **`.claude/rules/crube-usage.md`** — crubeの使い方（MCPの`crube`とCLI、言語の渡し方、場所の探し方、英語と日本語の説明の保ち方）。**場所を探す前、ファイルを足す・動かす・消す前に読む**
- **`.claude/rules/mtqg-cli.md`** — mtqg本体とのつながり方（子プロセス起動、`--json`、エラーの扱い）
- **`.claude/rules/ui.md`** — UIの方針（英語・文字に頼らない、6画面、機能を足さない原則、レイアウト詳細は未定）
- **`.claude/rules/dependencies.md`** — npm依存の線引き
- **`.claude/rules/directory-structure.md`** — ディレクトリ構成と、ファイルの置き場所の判断基準。**新しいファイルを追加するときに読む**
- **`.claude/rules/testing.md`** — テスト方針（拡張のテスト、期待値の決め方、動かして確かめる手順、Bashサンドボックス・CIの落とし穴）
- **`.claude/rules/datetime.md`** — 日時の扱い（データは UTC で持ち、表示だけ利用者のタイムゾーンに直す。瞬間で比べる、時計を差し替える）。**日時を保存・表示・比較するコードを書くときに読む（mtqgの記録の日時を表示する画面も含む）**
- **`.claude/rules/working-with-human.md`** — 人間とのやり取り（頼み方の3種類、小さなつまずきの頼み方、確認の自動化、見え方を変えるときの了承）。**人間に何かを頼む前に読む**
- **`.claude/rules/naming.md`** — 命名規則（mtqgの用語対応表をそのまま使う）
- **`.claude/rules/distribution.md`** — 配布方法（タグで動くリリース（`.vsix`を添付した GitHub Release まで自動）、Marketplaceへの公開は人間）
- **`.claude/rules/documentation.md`** — ドキュメントの書き方（例の値は道具で求める、`docs/design/`に書く経緯の線引き。そのほかは未記入で、決まったら書く）

これらのルールファイルは、実装中に得た細かい気づき・教訓をAI自身が育てていくものである。新しく気づいたルール・踏んだ落とし穴があれば、該当するファイルに追記すること。どのファイルにも当てはまらない新しい種類の気づきであれば、新しいルールファイルを作ってよい（作ったらこの一覧にも足すこと）。

## 文書と今のコードが食い違うとき

- **文書（`AGENTS.md`・`CLAUDE.md`・`.claude/rules/`・`docs/`・コメント）の書き方と、すでにあるコードの書き方が食い違うときは、コードの書き方に従う。** 命名・構成・エラーの扱い・テストの形などは、文書の例より、今のコードで実際に使われている形に合わせて書く
- **見つけた食い違いは、その作業の最後の返答で全部挙げる。** 文書のどこと、コードのどこが、どう違うかを1件ずつ書く。どちらに合わせて直すかは人間が決めるので、文書もコードも、その場では直さない（`.claude/rules/working-with-human.md` 1章「別の作業の流れで見つけた問題は、先に直さず提案する」）

## 開発の進め方

- **`PLAN.md`は使わない。mtqgで記録する。** `mtqg context`だけでこのリポジトリの現状・次にやることが分かる状態を保つ（`.claude/rules/mtqg-usage.md`）
- **ファイルの変更は、AIの組み込みのファイル編集の道具で行う**（Claude Codeは`Edit`・`Write`、Codexは`apply_patch`）。Bashでの書き換え（`sed -i`・リダイレクト）はしない（ビルドとcrubeのフックが動かない。下の「権限と設定」）
- **このリポジトリの中の場所は、まずcrubeで引く**（MCPの`find`・`tree`・`show`、または`crube find …`）。ファイル・ディレクトリを足す・動かす・消すときは、同じ変更の中で英語と日本語の説明を直し、コミットの前に両方の言語で`crube status --require all --lang en`・`--lang ja`を通す（`.claude/rules/crube-usage.md`）
- 実装後は`.claude/rules/testing.md`に従い、ビルド確認に加えて実際の動作確認（`qsoku check`、必要に応じて`qsoku test`・`qsoku trivy`・`qsoku shellcheck`）を行うこと。判断に迷ったら実行する側に倒すこと
- 依存を足すときは`.claude/rules/dependencies.md`の線引きに従う。足したら、Trivyでライセンス・脆弱性を確認すること（`qsoku trivy`）

## 守ること（設計の芯）

実装の細部より優先する。これを崩す変更は、実装する前に必ず相談すること。

- **役割外のものを足さない。** 新しいデータや操作を増やさず、すでにある記録を「書きやすく、見やすく」する（`.claude/rules/ui.md`「UIは豊かにするが、機能は足さない」）
- **データの解釈はmtqg本体のCLIに任せる。** `.mtqg/`の中を直接読み書きしない
- **UIは英語、文字に頼らない。** 色だけで意味を伝えない

## ドキュメントの言語

- **`CLAUDE.md`・`.claude/rules/`・`docs/design/`は日本語のみ**
- **コード・コメント・コミットメッセージ・UIの文言は英語**

## gitの扱い（AIの作業として）

- **pushは人間が行う。** AIはコミットまでで止めること。`git push`はAIの設定（`.claude/settings.json`・`.codex/rules/`）で禁止されている
- 作業の区切りでこまめにコミットしてよい（消してしまったときに戻せるように）
- `git reset --hard`・`git clean`は、コミットしていない作業を消すので、使う前に必ず理由を説明すること
- **Marketplaceへの公開（`vsce publish`）は人間が行う。** `.claude/settings.json`で拒否されている
- **コミット前に`git config user.email`／`user.name`を確認する。** このリポジトリの`.git/config`に、本来の設定（`amisonnet8`／`65074207+amisonnet8@users.noreply.github.com`、GitHubのプライバシー用noreplyアドレス）を上書きする`[user] name=demo email=a@b.c`が紛れ込んでいたことがあった（2026-09-26、原因不明の別セッション・別環境が同じ作業ディレクトリを操作した痕跡と推測。同時期にmtqgへも英語のテストデータが誤って登録されていた）。**修正時、ローカルの上書きを一度unsetしてグローバル設定（`amisonnet8@gmail.com`）にフォールバックさせてしまったが、これも本来このリポジトリで使うべきアドレスとは違っていた**（人間の指摘で発覚）。改めて`.git/config`にローカルで`user.email = 65074207+amisonnet8@users.noreply.github.com`・`user.name = amisonnet8`を設定し直した（グローバル設定は変更していない）。すでにpush済みの過去のコミット（`0557d6d`以降）はそのまま放置と決まっている（履歴の書き換え・force-pushはしない）が、**今後は同じことが再発しないよう、コミットする前に`git config user.email`を一度確認し、`65074207+amisonnet8@users.noreply.github.com`と違う値ならローカルの上書き（`.git/config`の`[user]`セクション）を疑う**

## 権限と設定

**AIの権限と配線は、人間が管理する。** Claude Codeは`.claude/settings.json`（詳しくは`CLAUDE.md`）、Codexは`.codex/config.toml`・`.codex/hooks.json`・`.codex/rules/`。AIはこれらを書き換えない。変えたいときは、変更案を`.claude/rules/working-with-human.md` 2章の形で示す（人間が貼るだけで済む形にする）。

- 禁止：`git push`、`gh pr merge`、`gh release create`、`vsce publish`
- 実行前に確認：`git reset --hard`、`git clean`、`sudo`、`gh pr create`
- **シェルのコマンドはサンドボックスの中で動く。** 書き込み先とネットワーク接続先が絞られている（どちらのAIも同じ範囲）。拒否されたら、自分で回り道を探し続けず、原因と、設定のどこに何を足すかを短く頼む（許可を広げるかは人間が判断する）。落とし穴は`.claude/rules/testing.md`「Bashサンドボックスの落とし穴」
- 確認を求められた場合、無理に実行しようとしない
- **フック**（どちらのAIでも同じ働き）：セッションの開始時に`mtqg context`を出し、記録していない作業があれば終わる前に促す（mtqg）。TypeScriptと設定のファイル（`.ts`・`package.json`・`tsconfig.json`）を編集の道具で変えると`qsoku build`が動き、失敗すると理由が返る（複数ファイルにまたがる編集の途中は、一時的に失敗することがある）。ファイルを作ると、説明の無いパスを言語ごとに知らせる（止めはしない。crube）。スクリプトは`.claude/hooks/`にあり、どちらのAIの入力も読む
- **MCP**：mtqgとcrube。crubeの言語は、道具の引数`lang`（CLIは`--lang`）でいつも明示する（`.claude/rules/crube-usage.md`）

## Codexで作業するとき

- 配線は`.codex/`にある（人間が管理する）：`config.toml`（mtqg・crubeのMCPサーバー、シェルでのmtqgの記録者`MTQG_AUTHOR_KIND=ai`・`MTQG_AUTHOR_NAME=codex`（MCP経由の記録者は`ai`/`codex-mcp-client`。`.claude/rules/mtqg-usage.md`「記録者」）、サンドボックスの書き込み先と接続先）、`hooks.json`（上の「フック」）、`rules/`（禁止・確認するコマンド）。**Codexは、人間がこのプロジェクトを信頼したときだけ`.codex/`を読む**
- **フックは、人間がターミナルのCodexの`/hooks`で中身を信頼するまで動かない**（拡張からは信頼できない。信頼したフックはサンドボックスの外で動く）。コンテナを作るたび、または`.codex/hooks.json`を変えたら、人間がリポジトリのルートで`"$(ls ~/.vscode-server/extensions/openai.chatgpt-*/bin/linux-x86_64/codex | tail -1)" --no-daemon`を起動し、`/hooks`で中身を確かめて信頼する。**設定やフックの信頼を変えたら、Codexを起動し直す**（設定は起動したときにだけ読まれる）。フックが動いているかは、次で見分ける（ビルドのフックは、成功すると何も返さない）。新しいファイルを作ってもcrubeの知らせが返らないときは、編集のあとのフック（`PostToolUse`）が動いていない。開始時のフック（`SessionStart`）が動けば、セッションの初めに`mtqg context`が届く。動いていなければ、原因と、人間にしてほしいこと（信頼、起動し直し、Codexやmtqgの版の確認など）を伝える
- 古いmtqg（`mtqg version`がv1.3.0より前）では動かないので、`go install github.com/amisonnet8/mtqg/cmd/mtqg@latest`で入れ直すよう人間に頼む
- Codexのシェルでは`GOFLAGS=-buildvcs=false`にしてある（Codexのサンドボックスでは`/tmp/.git`が空の読み取り専用に見え、Goが一時ディレクトリをgitのリポジトリと思い込んで失敗するため）
- **`qsoku test`と`xvfb-run`は、サンドボックスの中では動かない**（本物のVS Codeを起動するため。Claude Codeでは`excludedCommands`でサンドボックスの外で動かしている）。Codexでは、承認を求めてサンドボックスの外で動かす
- **Codexのサンドボックスは、本物の`/tmp`に空の`.git`などを作り、Codexを止めても残る。** これがあると、`/tmp`の下の一時ディレクトリがgitのリポジトリの中とみなされ、Claude Code（や人間）の側でも単体テストが落ちることがある。見分け方と頼み方は`.claude/rules/testing.md`「Bashサンドボックスの落とし穴」
- **`.agents/`と`.codex/`は、Codexのサンドボックスでは書き込めない。** Skillや設定を直す必要があるときは、案を示して人間（またはClaude Code）に頼む
- ルールの中の`AskUserQuestion`（推奨を先頭にした選択肢で聞く）は、同じ形の選択肢を会話で示すことと読み替える

## mtqgでの記録について

作業の中で生まれる「気づき・やること・質問と答え・不具合とそのやり取り・用語の合意・この先も効き続ける決まり事」は、コードにもコミットにも残らず、チャットの履歴やメモアプリに散って失われやすい。`mtqg`（`m`emo & rules・`t`odo・`q`a & bugs・`g`lossary）はそれを`.mtqg/journal.jsonl`に追記し、gitに乗せて共有する。使い方は`.claude/rules/mtqg-usage.md`。`.mtqg/`には決まり事（rule）を9件登録済み——`mtqg context`で確認できる。AIからは、フック（Claude Codeは`.claude/settings.json`、Codexは`.codex/hooks.json`の`mtqg hook`）とMCPサーバー（Claude Codeは`.mcp.json`、Codexは`.codex/config.toml`の`mtqg mcp`）の両方で使える。

## ルール・スキルの提案

作業を進める中で、以下に気づいたら、都度こちらから提案すること（提案するだけで、勝手に作成・適用はしない。判断はこちらが行う）。

- **新しいルールにした方がよさそうな知見**: 同じ種類の判断や落とし穴に複数回遭遇した、既存の`.claude/rules/`のどれにも当てはまらない、といった場合。どのファイルに追記すべきか、あるいは新規ファイルが必要かも合わせて提案する
- **Skill化した方が効率的そうな作業**: 「同じ手順を3回目繰り返している」など、パターン化できそうな一連の作業に気づいた場合。まだ実装が薄い段階では無理に提案する必要はない。パターンが実際に繰り返されてから提案すること

提案は気づいたタイミングで随時行ってよく、まとめて報告するために貯めておく必要はない。
