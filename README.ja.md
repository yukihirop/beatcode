<p align="center">
  <img src="docs/images/banner.png" alt="beatcode — コードを、音ゲーとして叩く。" width="880">
</p>

<p align="center">
  <a href="README.md">English</a> · <b>日本語</b>
</p>

`beatcode` はターミナルで遊ぶ音ゲーです。落ちてくるノーツは本物のソースコードのトークンで、
種類ごと(キーワード・識別子・演算子・リテラル)の列を流れてきます。判定ラインで叩いて、
1 曲叩き切ると関数が 1 つ書き上がります。

[![beatcode の紹介動画を見る(93 秒・音あり)](https://raw.githubusercontent.com/yukihirop/beatcode/main/docs/images/intro-poster-ja.png)](https://github.com/user-attachments/assets/79ab993d-a142-4e19-a7a9-4f5a8c834f80)

<p align="center"><sub>紹介動画(93 秒・音あり)。遊ぶ場面の曲は魔王魂の「シャイニングスター」。音楽: <a href="https://maou.audio/">魔王魂</a>。BGM: Song: Elektronomia - Sky High [NCS Release]. Music provided by NoCopyrightSounds. Free Download/Stream: <a href="http://ncs.io/skyhigh">http://ncs.io/skyhigh</a> Watch: <a href="http://youtu.be/TW9d8vYrVFQ">http://youtu.be/TW9d8vYrVFQ</a></sub></p>

https://github.com/user-attachments/assets/080aa2af-de00-4f89-b1c4-124ac10cd027

<p align="center"><sub>30 秒のデモ(音あり): 魔王魂の「シャイニングスター」(♩=158)を同梱の Rust の譜面で。叩いているのは画面を読む小さなボットです。音楽: <a href="https://maou.audio/">魔王魂</a></sub></p>

この repo には入れるためのスクリプトと、リリースのバイナリを置いています。ソースコードは公開していません。

## 入れ方

macOS 11 以降(Apple シリコン・Intel)。Linux にはまだ対応していません。

**Homebrew**

```sh
brew tap yukihirop/beatcode https://github.com/yukihirop/beatcode
brew trust --formula yukihirop/beatcode/beatcode
brew install beatcode
```

最近の Homebrew は、よその tap の formula を信頼すると決めたものしか読みません([Tap Trust](https://docs.brew.sh/Tap-Trust))。2 行目で beatcode の formula だけを信頼します。お使いの Homebrew に `brew trust` が無ければ、その行は飛ばしてください。

**npm**

```sh
npx beatcode            # 入れずに動かす
npm install -g beatcode # コマンドとして入れる
```

初めて動かしたときに、そのマシンに合うバイナリを GitHub Releases から落とし、SHA-256 を確かめて
`~/.cache/beatcode/npm/<版>/` に置きます。Node.js 18 以降。

**入れるスクリプト**

```sh
curl -fsSL https://beatcode.run/install.sh | sh
```

`~/.local/bin` に `beatcode` を置きます。置き場所は `BEATCODE_INSTALL_DIR`、版は `BEATCODE_VERSION=0.1.0` で選べます。

入ったかは `beatcode --version` で確かめられます。

## はじめ方

| | |
| --- | --- |
| **遊ぶ** | `beatcode`(曲選びの画面)か `beatcode path/to/file.rs` |
| **整える** | `beatcode skills` のあと、Claude Code か Codex で **`/beatcode-setup`** |
| **Spotify / YouTube Music / AI とつなぐ** | `beatcode setup` |
| **コマンドの一覧** | `beatcode --help` |

4 列のキーは既定で **D F J K**。**遊ぶ前に日本語入力を英数にしてください。**日本語入力のままだとキーがゲームに届きません。

- **どんなコードも譜面になります。**同梱の曲、手元の git repo、自分の GitHub の repo、
  その場で AI に書いてもらった譜面で遊べます。長いファイルは関数ごとに 1 つの譜面に切ります
- **7 つの言語。**Rust・Python・Go・TypeScript・JavaScript・Ruby・PHP(コメントはノーツになりません)。
  日本語と英語の文章(`.md` / `.txt`)も遊べます
- **Spotify の曲に合わせて。**お気に入りの曲を beatcode の中で流し、テンポとノーツの位置は
  曲の音を手元で解析して決めます。外へは何も送りません。YouTube Music(デスクトップアプリ Pear Desktop を操る)でも遊べます
- **4 / 6 / 8 列、NORMAL / HARD / EXTREME。**列を増やすとトークンの種類が細かく分かれます。
  HARD は曲の音が鳴る裏拍にノーツを足し、長い文字列が長押しになります。
  EXTREME は同じコードを 16 分音符に詰め、同時押しと長押しが入ります
- **BME モード。**曲選びの `m` で替えると、コードの並びではなく、AI が曲に合わせて書いたノーツ(`.bme`)で遊べます。
  曲(Spotify / YouTube Music)と AI の頼む先が要ります。AI に送るのは曲名・アーティスト・拍と解析した強さの数字だけで、
  曲の音やコードは送りません
- **覚えています。**最後まで遊んだ回は履歴に残り、選べば同じ曲と譜面でもう一度遊べます

コンボの声(VOICEVOX / AivisSpeech)は `afplay` で鳴らします。

## つながるもの

真ん中はターミナルで動く Rust のバイナリ 1 本で、周りはどれも「あると楽しみが増える」ものです。
つながっていなくても、同梱の譜面と無音で遊べます。

![beatcode を支える外部サービス: 曲(Spotify・YouTube Music)、生成 AI(OpenRouter・OpenAI・Google AI Studio)、コンボの声(VOICEVOX・AivisSpeech)、GitHub(Gist・リポジトリ)、共有(X・ランキング)、AI エージェント(Claude Code・Codex)](https://raw.githubusercontent.com/yukihirop/beatcode/main/docs/images/architecture-ja.png)

## プラグイン

ほかの言語(C・C#・CSS・HTML・JSON・Shell・TOML・YAML・Zig・中国語の文章)と AI の頼む先(Ollama・Google AI Studio)は
プラグインで足せます。beatcode と一緒に配っています。

```sh
beatcode plugins install        # 一覧
beatcode plugins install c zh   # C と中国語の文章を入れる
beatcode plugins uninstall c
beatcode plugins                # 読めたか確かめる
```

入れたものは `~/.local/share/beatcode/plugins/` に置きます。

## やめ方

Claude Code か Codex で `/beatcode-teardown` を打つと、beatcode が置いた設定・履歴・キャッシュ
(`~/.config/beatcode/`・`~/.cache/beatcode/`)と入れたプラグイン(`~/.local/share/beatcode/`)を片付けます。そのあと、入れた方法に合わせてコマンドを消します。

| 入れた方法 | 消し方 |
| --- | --- |
| Homebrew | `brew uninstall beatcode && brew untrust --formula yukihirop/beatcode/beatcode && brew untap yukihirop/beatcode` |
| npm | `npm uninstall -g beatcode`(落としたバイナリは `~/.cache/beatcode/npm/` にあります) |
| 入れるスクリプト | `rm ~/.local/bin/beatcode` |

---

## ライセンス

`beatcode` は著作権者がすべての権利を持つソフトウェアです。公式の配布元(この repo の Releases・Homebrew の formula・
npm の `beatcode`・`beatcode plugins install`)から入れたバイナリを、個人が非商用で動かすことだけ許可しています。
再配布・公開・共有・販売・サブライセンス・改変・リバースエンジニアリング、製品やホスティングサービスへの組み込みは禁止です。
詳しい条件は [LICENSE](LICENSE) を確認してください。
