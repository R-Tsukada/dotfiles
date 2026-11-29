# Neovim カスタム操作ガイド

この設定で追加・変更しているキーマップとコマンドの一覧。Vim標準の基本操作は省略しています。

`Space ff` は Space → f → f の順に押します。大文字・小文字は区別します。特記のないキーマップはノーマルモード用です。`Alt` は設定中の `<M-…>` に対応します。

## 操作一覧・編集補助

| キー／コマンド | モード・場所 | 動作 |
| --- | --- | --- |
| `Space ?` / `:KeymapHelp` | ノーマル | 現在のSpaceキーマップとカスタム操作の一覧を表示。`q` / `Esc` で閉じる |
| `Ctrl+s` | ノーマル・挿入 | 保存。挿入モードを維持したまま保存できる |
| `Esc Esc` | ノーマル | 検索ハイライトのON/OFFを切り替える |
| `(` / `{` / `[` / `'` / `"` | 挿入 | 対になる閉じ文字を挿入し、その間にカーソルを置く |
| `r` | Quickfixウィンドウ | `:Qfreplace` を起動し、Quickfixの項目を編集して置換する |

## ファイル検索・ファイルツリー

| キー | コマンド | 動作 |
| --- | --- | --- |
| `Space ff` | `:FzfPreviewProjectFilesRpc` / `:FzfPreviewDirectoryFilesRpc` | Git管理下ではプロジェクト内、管理外では現在のディレクトリ内のファイルを検索（`:pwd`で検索場所を確認） |
| `Space fg` → 検索語 → `Enter` | `:FzfPreviewProjectGrepRpc {検索語}` | プロジェクト内の文字列を検索。`Space fg` の直後はコマンドラインに検索語を入力する |
| `Space fb` | `:FzfPreviewBuffersRpc` | 開いているバッファから選択 |
| `Space fh` | `:FzfPreviewCommandPaletteRpc` | コマンド履歴から選択・実行 |
| `Space e` | `:Fern . -drawer` | 現在の作業ディレクトリをファイルツリーで表示 |
| `Space E` | `:Fern . -drawer -reveal=%` | ファイルツリーを開いて現在のファイルを表示 |

Fernでは隠しファイルを最初から表示します。

### ゴミ箱への移動（WSLでの準備）

`Space e`でファイラ（Fern）を開き、対象のファイル上で`Shift+D`（大文字の`D`）を押すと、ファイルをゴミ箱へ移動できます。

WSLでは標準の状態で利用できるゴミ箱コマンドがないため、この操作が失敗することがあります。WSLで使う場合は、以下のいずれかの方法で`trash-cli`をインストールしてください。

Ubuntu・Debian系のWSLでaptを使う場合：

```sh
sudo apt install trash-cli
```

WSLに導入したHomebrewを使う場合：

```sh
brew install trash-cli
```

両方を実行する必要はありません。WSL側にインストールし、Neovimからゴミ箱コマンドを実行できるようにしてください。

## プロジェクト内の検索と置換

`Space fg` は、検索語を渡してからripgrepを実行する操作です。検索結果の画面にある `ProjectGrep>` は、取得済みの結果をさらに絞り込むための入力欄です。

1. `Space fg` を押し、画面下のコマンドラインに検索語を入力して `Enter` を押す。
2. 検索結果で、置換したい行を `Tab` で選択する。複数選択できる。
3. `Ctrl+q` で選択した行をQuickfixへ送る。
4. `:copen` でQuickfixを開き、Quickfix内で `r` を押す。
5. 開いた置換用バッファで内容を編集するか、次のように置換コマンドを実行する。

   ```vim
   :%s/oldName/newName/gc
   ```

   `g` は行内のすべてを対象にし、`c` は1件ずつ確認します。確認では `y` で置換、`n` でスキップします。確認なしなら `:%s/oldName/newName/g` を使います。

6. 置換結果を確認して `:w`。選択した検索結果に対応する元ファイルへ反映・保存される。

全検索結果を対象にしたい場合は、fzf画面で `Ctrl+a` で全選択してから `Ctrl+q` を押します。バッファ一覧の `Space fb` では `Ctrl+q` の意味が異なるため、この置換フローには使いません。

## Markdown表示（render-markdown.nvim）

### ブラウザプレビューとの併用

`markdown-preview.nvim`も導入しています。編集画面の装飾はrender-markdown、Mermaidや文書全体の確認はブラウザで使い分けます。

| キー | 操作 |
| --- | --- |
| `Space mp` | 現在のバッファのインライン装飾を切替 |
| `Space mb` | ブラウザプレビューを開始・停止 |
| `Space mB` | ブラウザプレビューを停止 |

Markdownファイルで`:MarkdownPreview`も使えます。編集内容は自動更新され、スクロールも同期します。他のバッファへ移ってもプレビューは維持します。ブラウザ側のMermaid描画にmmdcやtermaidは不要です。

Node.jsとnpmが必要です（このPCは導入済み）。Macは`brew install node`、Debianは`sudo apt install nodejs npm`などで準備します。Lazyのbuildでサーバー用の依存パッケージを導入し、Node.jsで実行します。導入に失敗した場合は`:Lazy build markdown-preview.nvim`で再実行してください。

Macでは標準ブラウザを使います。Debian（WSL2）ではWindows側のブラウザを開くため`wslview`を使用します。WSLのDebian側で次を実行してください。

```sh
sudo apt update
sudo apt install wslu
```

ブラウザが自動で開かない場合は、Neovimのメッセージに表示されるプレビューURL（`:messages`でも確認可能）をWindowsのブラウザへ貼り付けてください。

編集画面で見出し・表・リンク・チェックボックスを装飾します。`Space mp`（`:RenderMarkdown buf_toggle`）で現在のバッファの表示を切り替えます。md-readableの`Space ms/mf/me/mq`は廃止しました。

H1〜H6は①〜⑥と背景色で区別し、H1・H2は下線付きです。カーソル行と前後1行はリンク・チェックボックス・表などの装飾を外し、元の記法を表示します。挿入モードも元の記法で編集できます。診断は`:checkhealth render-markdown`を使います。

Mermaidの図はrender-markdown単体では描画しません。Obsidianで確認するか、以下のtermaidをターミナルから実行してください。

### termaidのインストール（Mac・Debian／WSL2）

[termaid](https://github.com/fasouto/termaid)はMermaidをUnicodeの罫線や矢印で描く外部ツールです。WezTermでも画像表示機能に依存せず図を確認できます。

#### Mac

Homebrewを導入済みの場合：

```sh
brew install termaid
```

uvを導入済みなら、代わりに次の方法でもインストールできます。このPCではこちらを使用しています。両方を実行する必要はありません。

```sh
uv tool install termaid
```

#### Debian（WSL2）

Windows側ではなく、Neovimを実行するDebianのシェル内で実行します。pipxで専用のPython環境に分けてインストールします。

```sh
sudo apt update
sudo apt install pipx
pipx ensurepath
pipx install termaid
```

インストール後はシェルを開き直してPATHを反映してください。Debian側にuvを導入済みなら、Macと同じ`uv tool install termaid`も使えます。

#### 動作確認

```sh
termaid --help
echo 'graph LR; A-->B-->C' | termaid
```

Neovimでは`:echo executable('termaid')`が`1`なら検出できています。`0`なら、`~/.local/bin`がPATHに含まれているか確認し、新しいシェルからNeovimを起動してください。

#### ターミナルから使う

```sh
termaid diagram.mmd
termaid --markdown README.md
```

render-markdown.nvimからtermaidは自動実行しません。必要なときにターミナルから使います。

### コールアウト記法

Markdown（`.md`）では、引用の先頭に`[!種類]`を書きます。本文の各行にも`>`を付け、別のコールアウトとの間には空行を入れます。

```markdown
> [!TIP]
> ヒントの本文

> [!WARNING] 実行前に確認
> 注意事項の本文
> 複数行の本文も書けます。

> [!NOTE] 読書で気づいたこと
> ここに自分の気づきを書きます。

> [!INFO] 補足情報
> 関連する情報をここに書きます。
```

`[!WARNING]`の後ろには任意のタイトルを書けます。種類名は大文字・小文字を区別しません。`TIPS`ではなく`TIP`を使います。

以下はObsidianで使うコールアウトの種類です。閲覧画面での装飾対応はプラグインによって異なります。

| 用途 | 種類 |
| --- | --- |
| メモ・情報 | `[!NOTE]`、`[!INFO]` |
| 要約 | `[!ABSTRACT]`、`[!SUMMARY]`、`[!TLDR]` |
| やること | `[!TODO]` |
| コツ・ヒント | `[!TIP]`、`[!HINT]` |
| 重要事項 | `[!IMPORTANT]` |
| 注意事項 | `[!WARNING]`、`[!ATTENTION]`、`[!CAUTION]` |
| 疑問・確認事項 | `[!QUESTION]`、`[!HELP]`、`[!FAQ]` |
| 成功・完了 | `[!SUCCESS]`、`[!CHECK]`、`[!DONE]` |
| 失敗・不足 | `[!FAILURE]`、`[!FAIL]`、`[!MISSING]` |
| 危険・エラー | `[!DANGER]`、`[!ERROR]`、`[!BUG]` |
| 具体例 | `[!EXAMPLE]` |
| 引用 | `[!QUOTE]`、`[!CITE]` |

表示の色やアイコンは閲覧ソフトによって異なる場合があります。

`TIP: 本文`や`WARNING: 本文`はAsciiDoc（`.adoc`）用の記法です。Markdownファイルではコールアウトになりません。Obsidianでは閲覧ビューまたはライブプレビューで確認します。ソースモードでは記法がそのまま表示されます。

Mermaidの図はObsidianまたは外部のtermaidで確認します。


## Markdownのソース表示

通常は装飾表示し、カーソル行と前後1行では元の記法を表示します。挿入モードでは全文の元の記法を表示します。`Space mp`で装飾を無効にすることもできます。Thino入力欄は装飾なし、Obsidian独自UIも無効です。

## Obsidianのリンク補完

選択モードの`Space on`は、タイトル入力ポップアップを開いてから選択範囲を抽出します。Enterで確定、Escで通常モードに移ってからもう一度Escでキャンセルできます。空欄やキャンセルではノートを作成しません。通常モードの`Space on`は従来どおり新規ノート作成です。

Markdownと `Space oq` のメモ欄で、`[[QA`のように`[[`の後へ2文字以上入力するとCocの`[Vault]`候補が表示されます。`[[`だけでは全Vault検索を行わないため、入力を待たされません。ファイル名やaliasesで絞り込めます。`Ctrl+n` / `Ctrl+p`で候補を選び、`Ctrl+y`で確定してください。Enterは箇条書きの改行用です。

例：`[[QA` → 候補選択 → `[[アジャイル品質パターン_QAtoAQ_用語定義]]`。同名ファイルを区別する必要がある場合、リンク先にはVault内の相対パスを挿入します。閉じ括弧は自動追加され、すでに `[[]]` の内側で入力している場合は重複させません。ノートの新規作成は行いません。

この補完にはCocが認識できるNode.js、ripgrep、`OBSIDIAN_VAULT_PATH`の設定が必要です。設定追加後はNvimを再起動してください。

## Markdownの箇条書き入力

`bullets.vim`をLazyで管理しています。Markdownと `Space oq` のメモ入力欄で有効です。

| 操作（挿入モード） | 動作 |
| --- | --- |
| 項目を書いて `Enter` | `-` / `*` / `+` の箇条書きを継続。番号付きリストは次の番号を挿入 |
| `Ctrl+t` | 項目を1段深くする（子リストにする） |
| `Ctrl+d` | 項目を1段浅くする |
| 空の項目で `Enter` | 子リストなら1段戻り、最上位なら箇条書きを終了 |

改行時は現在の階層を維持し、項目間に空行は追加しません。階層変更時はプラグインの規則に従って記号や番号の形式も変わる場合があります。

## 定義ジャンプ（TypeScript / Playwright POM）

| キー | 動作 |
| --- | --- |
| `gd` | カーソル下の関数・メソッド・クラス・変数の定義へジャンプ（Coc） |
| `Ctrl+o` | ジャンプ前の場所へ戻る |
| `Ctrl+i` | ジャンプ履歴を進む |

PlaywrightでPOM（Page Object Model）を使う場合、テスト内の `await loginPage.login()` の `login` にカーソルを合わせて `gd` を押すと、型が解決できる場合はPage Object側のメソッド定義へ移動できます。`new LoginPage(page)` の `LoginPage` でも定義へ移動できます。確認後は `Ctrl+o` でテストに戻ります。Spaceを付けず、ノーマルモードで `g` → `d` の順に押します。

`coc-tsserver` がTypeScriptの型情報を使います。初回は言語サーバーの起動を待ってください。移動できない場合はimport先・型情報・プロジェクトの `tsconfig.json` を確認し、`:CocList extensions` / `:CocInfo` で拡張の状態やエラーを確認できます。コマンドで実行する場合は `:call CocActionAsync('jumpDefinition')` です。

## アウトライン（TypeScript / TSX / Markdown）

| キー | コマンド | 動作 |
| --- | --- | --- |
| `Space fo` | `:CocCommand fzf-preview.CocOutline` | 現在のファイルのアウトラインをfzfで検索。選択候補のコードをプレビューし、Enterで移動 |
| `Space fO` | `:CocOutline` | 現在のファイルのアウトラインをサイドバーに表示 |

TypeScript / TSXでは関数・クラス・interfaceなど、Markdownでは見出しとその階層が対象です。fzf画面では `Ctrl+d` / `Ctrl+u` でプレビューをスクロール、`?` でプレビュー表示を切り替えます。サイドバー内では `Enter` で移動、`t` で展開・折りたたみ、`f` で絞り込み、`Esc` で閉じます。

対応拡張は `coc-tsserver`、`@yaegassy/coc-marksman`、`coc-fzf-preview` です。`lua/plugins/coc.lua` の `coc_global_extensions` に登録しているため、別環境でも未導入の拡張をCoc起動時にインストールします。Marksman本体はPATH上になければ拡張がダウンロードします。Universal Ctagsはこの方式では不要です。

初回は言語サーバーの起動を待ってから操作してください。表示されない場合は `:CocList extensions` で拡張の状態、`:CocInfo` でエラーを確認できます。

## バッファ・Git・ターミナル

| キー／コマンド | 動作 |
| --- | --- |
| `Space n` | 次のバッファ |
| `Space p` | 前のバッファ |
| `Space bd` | 現在のバッファを閉じる（ファイルの削除ではない） |
| `Space gg` / `:LazyGit` | LazyGitを開く |
| `Ctrl+\` | ToggleTermのターミナルを開閉。縦分割・画面幅の40% |
| `:T` | 下側に高さ20行のターミナルを新規作成 |
| `:T npm run dev` | 下側のターミナルで指定コマンドを実行 |
| ターミナル内の `Esc` | ターミナル入力モードを抜ける |

## Claude Code

AI連携は[claudecode.nvim](https://github.com/coder/claudecode.nvim)を使用します。各PCにClaude Code CLIを導入・認証し、Neovimから`claude`を実行できるようPATHを設定してください。ターミナル連携にはsnacks.nvimを使用します。

| キー | 動作 |
| --- | --- |
| `Space ac` | Claude Codeを開閉 |
| `Space af` | Claude Codeへ移動 |
| `Space ar` | セッションを選んで再開 |
| `Space aC` | 直前のセッションを再開 |
| `Space am` | モデルを選択 |
| `Space ab` | 現在のファイルを追加 |
| 選択中に`Space as` | 選択範囲を送る |
| `Space aa` | 変更差分を承認 |
| `Space ad` | 変更差分を却下 |

`:ClaudeCodeStatus`で連携状態を確認できます。Claude Codeに依頼した変更は差分を確認して承認・却下します。Copilot、CopilotChat、Sidekick、MCPHubは削除済みです。旧`Space aa`（Sidekick開閉）は差分承認に変わっています。

## Playwright / neotest

| キー | 動作 |
| --- | --- |
| `Space tt` | カーソル付近のテストを実行 |
| `Space tf` | 現在のファイルのテストを実行 |
| `Space ts` | テスト一覧・結果を開閉 |
| `Space to` | テスト出力を開いて移動 |
| `Space tu` | Playwright UIを起動（`:NeotestRunNearestUI`） |
| `Space tp` | プロジェクト選択（`:NeotestPlaywrightProject`） |
| `Space tP` | プリセット選択（`:NeotestPlaywrightPreset`） |
| `Space tra` | テスト検出を更新（`:NeotestPlaywrightRefresh`） |
| `Space ta` | trace・動画などの添付を表示 |
| `Space tw` | カーソル付近のテストの監視を切り替え |
| `Space tW` | 現在のファイルのテストの監視を切り替え |

| 追加コマンド | 動作 |
| --- | --- |
| `:NeotestLogPath` | neotestログのパスを表示 |
| `:NeotestPlaywrightToggleQuiet` | Playwrightのquiet設定を切り替えて再設定。初期値はON |
| `:NeotestRunNearestUI` | 現在のファイルをPlaywright UIで開く。カーソル行に `test(...)` / `describe(...)` の名前があれば絞り込みを試みる |

通常のneotest実行はファイル位置からPlaywrightのルートを推定します。UI起動は独自のコマンド生成処理を使い、現在の作業ディレクトリで実行します。UIのテスト名絞り込みは引用符処理に既知の懸念があり、未修正です。

`Space td` はDAPの動作確認まで未割り当てです。`Space tP` はプリセット選択画面を開く操作で、直接デバッグ・headed実行するキーではありません。

## Obsidian

### 日次ノートへメモを記録する

`Space oq` または `:ThinoCapture` で右側に入力サイドバーを開きます。どのファイルを編集していても利用できます。

1. サイドバーにメモを書く。複数行も入力できます。
2. `Ctrl+s`（挿入・ノーマル両対応）または `:w` で、保存時点の今日の日次ノートへ記録します。
3. 記録成功後は入力欄が空になり、続けて次のメモを書けます。

日次ノートの `## Diary` セクション末尾へ `- HH:MM 内容` 形式で追記します。2行目以降はインデントして同じメモに含めます。見出しがなければ追加し、その日のファイルがなければobsidian.nvimの日次テンプレート設定で作成します。

記録先は既存のVault・日次フォルダ設定を使用します。見出しは環境変数 `OBSIDIAN_CAPTURE_HEADING` で変更でき、未設定なら `## Diary`、空文字ならファイル末尾へ追記します。

ノーマルモードの `q` で入力欄を閉じます。未送信の下書きは同じNvimセッション内に保持し、`Space oq` で再表示できます（Nvim終了後の復元には非対応）。入力だけでは日次ノートに保存されません。

今日の日次ノートに未保存の編集があっても、その内容を保持してメモを追記し、日次ノート全体を保存します。連続して記録できます。失敗した場合は日次ノートの既存編集と入力欄のメモを残します。現在編集している別ファイルは保存せず、日次ノートを画面に開く必要もありません。

| キー | コマンド | 動作 |
| --- | --- | --- |
| `Space on` | `:ObsidianNew` | 新規ノート |
| `Space oo` | `:ObsidianOpen` | Obsidianアプリで開く |
| `Space of` | `:ObsidianQuickSwitch` | ノート名で検索 |
| `Space os` | `:ObsidianSearch` | ノートの内容を検索 |
| `Space ot` | `:ObsidianToday` | 今日のデイリーノート |
| `Space oy` | `:ObsidianYesterday` | 昨日のデイリーノート |
| `Space om` | `:ObsidianTomorrow` | 明日のデイリーノート |
| `Space ob` | `:ObsidianBacklinks` | バックリンク一覧 |
| `Space ol` | `:ObsidianLinks` | リンク一覧 |
| `Space oc` | `:ObsidianToggleCheckbox` | チェックボックス切り替え |
| 選択中に `Space ol` | `:ObsidianLink` | 選択範囲をリンク化 |
| 選択中に `Space on` | `:ObsidianExtractNote` | 選択範囲を新規ノートに抽出 |

行全体を抽出する場合は `V` → `j` / `k` で選択して `Space on` を押します。obsidian.nvim v3.9.0の行単位選択で発生する列位置エラーは、`config.obsidian-selection`で補正しています。

Vault関連のパスはdotfilesに書かず、すべて環境変数で指定します。既定値はありません。どれか1つでも未設定か空文字なら、プラグイン設定の読み込みでエラーになります。

| 環境変数 | 内容 |
| --- | --- |
| `OBSIDIAN_VAULT_PATH` | Vaultの絶対パス |
| `OBSIDIAN_DAILY_NOTES_FOLDER` | デイリーノートのフォルダ（Vault内の相対パス）。ノートはその下の年フォルダ（`2026/2026-11-03.md`）に作成 |
| `OBSIDIAN_TEMPLATES_FOLDER` | テンプレートフォルダ（Vault内の相対パス） |
| `OBSIDIAN_DAILY_NOTES_TEMPLATE` | デイリーノートのテンプレート（テンプレートフォルダ内のファイル名） |

- 新規・抽出ノートの保存先：Vaultのルート（タイトルにサブフォルダを明示した場合を除く）。デイリーノートは上記Dailyフォルダ
- ノートID：タイトル指定時はタイトル、未指定時はタイムスタンプ
- ノート選択UI：Telescope

新規・抽出時にタイトルを入力すると、現在の設定ではそのタイトルがファイル名になります（例：`QA2QAの用語` → `QA2QAの用語.md`）。空欄ならタイムスタンプ名になります。タイトルの `/` はフォルダ区切りとして扱われるため、通常のタイトルには使いません。

既存ノートのファイル名を変更する場合は、対象ノートを保存し、リンク上ではない位置で `:ObsidianRename QA2QAの用語` を実行します。プラグインがVault内の対応するリンクも更新します。見出し `# タイトル` は別途必要に応じて変更してください。保存先設定の変更だけでは既存ノートは移動しません。

ファイル名には内容が分かる名前を付け、略称や別の呼び方は先頭のYAMLの `aliases` に追加できます。別名の追加だけではファイル名は変わりません。

```yaml
aliases:
  - QA2QA
  - アジャイル品質パターン
```

複数のPCで使う場合は、各PCのシェル設定で上の環境変数を設定します。たとえばiCloudのVaultをmacOSのzshで使う場合は次のようになります。

```zsh
export OBSIDIAN_VAULT_PATH="$HOME/Library/Mobile Documents/iCloud~md~obsidian/Documents/<Vault名>"
export OBSIDIAN_DAILY_NOTES_FOLDER="Journal/Daily"
export OBSIDIAN_TEMPLATES_FOLDER="Config/Templates"
export OBSIDIAN_DAILY_NOTES_TEMPLATE="DailyNoteTemplate.md"
```

Obsidianアプリ側の設定（`.obsidian/daily-notes.json`の`folder`・`template`）と同じ値にそろえます。設定を変更した後は、新しいターミナルを開いてからNvimを起動します。

## 別PCでTreesitterの設定読み込みに失敗する場合

`module 'nvim-treesitter.configs' not found` は、現在の旧API向け設定に対して新版Treesitterが入っている場合に発生します。この設定では `branch = 'master'` を明示しています。設定を取得した後、Nvimで `:Lazy update nvim-treesitter` を実行し、完了後に再起動してください。

Tree-sitterは旧版のAPIを使用し、Neovim 0.12では`config.treesitter-compat`がクエリ処理を補います。Neovim本体を更新するだけでは、Treesitterのブランチの不一致は解消しません。Markdown表示は`render-markdown.nvim`を使用します。Homebrewで導入している場合、本体は`brew update` → `brew upgrade neovim`で更新できます。

## キー変更の対応表

| 以前のキー | 現在のキー |
| --- | --- |
| `Space b` | `Space p`（前のバッファ） |
| `Space ttu` | `Space tu`（Playwright UI） |
| `Space tpr` / `Space th` / `Space tdb` | `Space tP`（プリセット選択） |

`m` と `;` のプレフィックス上書きは削除済みです。Cocには現在、独自の定義ジャンプ・リネームなどのキーマップを追加していません。
