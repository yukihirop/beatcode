<p align="center">
  <img src="https://raw.githubusercontent.com/yukihirop/beatcode/main/docs/images/banner.png" alt="beatcode — Play your code as a rhythm game." width="880">
</p>

<p align="center">
  <b>English</b> · <a href="README.ja.md">日本語</a>
</p>

`beatcode` is a rhythm game for the terminal. The notes are the tokens of real source code. They fall
down lanes by kind (keyword, identifier, operator, literal), and you hit them on the judgment line.
Finish a song and you have typed out a function.

[![Watch the beatcode intro video (93 seconds, with sound)](https://raw.githubusercontent.com/yukihirop/beatcode/main/docs/images/intro-poster-en.png)](https://github.com/user-attachments/assets/c87de79b-29ef-4d32-a5c2-484e4f35e835)

<p align="center"><sub>The intro (93 seconds, with sound). Song: Elektronomia - Sky High [NCS Release]. Music provided by NoCopyrightSounds. Free Download/Stream: <a href="http://ncs.io/skyhigh">http://ncs.io/skyhigh</a> Watch: <a href="http://youtu.be/TW9d8vYrVFQ">http://youtu.be/TW9d8vYrVFQ</a>. In the play scenes: Janji - Heroes Tonight (feat. Johnning) [NCS Release]. Music provided by NoCopyrightSounds. Free Download/Stream: <a href="http://ncs.io/ht">http://ncs.io/ht</a> Watch: <a href="http://youtu.be/3nQNiWdeH2Q">http://youtu.be/3nQNiWdeH2Q</a></sub></p>

https://github.com/user-attachments/assets/d8a5349a-f6c9-4c3b-8c0f-7e6246f5ab61

<p align="center"><sub>30 seconds with sound: the last chorus of Heroes Tonight by Janji (feat. Johnning), on a TypeScript chart shared as a gist. A small bot that reads the screen did the hitting. Song: Janji - Heroes Tonight (feat. Johnning) [NCS Release]. Music provided by NoCopyrightSounds. Free Download/Stream: <a href="http://ncs.io/ht">http://ncs.io/ht</a> Watch: <a href="http://youtu.be/3nQNiWdeH2Q">http://youtu.be/3nQNiWdeH2Q</a></sub></p>

This repository holds the install scripts and release binaries. The source code is not public.

## Install

macOS 11 or later (Apple silicon or Intel). Linux is not supported yet.

**Homebrew**

```sh
brew tap yukihirop/beatcode https://github.com/yukihirop/beatcode
brew trust --formula yukihirop/beatcode/beatcode
brew install beatcode
```

Recent Homebrew loads formulae from other taps only after you trust them ([Tap Trust](https://docs.brew.sh/Tap-Trust)); this trusts just the beatcode formula. If your Homebrew has no `brew trust`, skip that line.

**npm**

```sh
npx beatcode            # run without installing
npm install -g beatcode # or install the command
```

The first run downloads the binary for your machine from GitHub Releases, checks its SHA-256, and keeps it
in `~/.cache/beatcode/npm/<version>/`. Node.js 18 or later.

**Install script**

```sh
curl -fsSL https://beatcode.run/install.sh | sh
```

It puts `beatcode` in `~/.local/bin`. Set `BEATCODE_INSTALL_DIR` to put it somewhere else, or
`BEATCODE_VERSION=0.1.0` to pick a version.

Check with `beatcode --version`.

## Get started

| | |
| --- | --- |
| **Play** | `beatcode` (song select) or `beatcode path/to/file.rs` |
| **Set up** | `beatcode skills`, then **`/beatcode-setup`** in Claude Code or Codex |
| **Connect Spotify / YouTube Music / AI** | `beatcode setup` |
| **See every command** | `beatcode --help` |

Default keys are **D F J K** for the four lanes. Switch your input method to plain ASCII before you play:
with a Japanese IME on, the keys never reach the game.

- **Any code is a chart.** Play the bundled songs, the git repos on your machine, your own GitHub repos,
  or a chart an AI writes for you on the spot. Long files are cut into one chart per function
- **Seven languages.** Rust, Python, Go, TypeScript, JavaScript, Ruby and PHP (comments are not notes).
  Plain text works too: Japanese and English `.md` / `.txt`
- **Play along to Spotify.** Your liked songs play inside beatcode, and the tempo and note positions come
  from analyzing the song's audio on your machine. Nothing is sent anywhere. YouTube Music works too (by driving the Pear Desktop app)
- **4, 6 or 8 lanes, NORMAL / HARD / EXTREME.** More lanes split tokens into finer kinds. HARD adds notes
  on the off-beats where the song hits, and long strings become hold notes. EXTREME packs the same code
  into 16th notes, with chords and hold notes
- **BME mode.** Press `m` on song select to play notes an AI wrote for the song (a `.bme` chart) instead of
  the code's own rhythm. It needs a song (Spotify / YouTube Music) and an AI provider. The AI only gets the
  title, the artist, the beats and the loudness numbers from the analysis: never the audio or your code
- **It remembers.** Every finished play goes to your history; pick one to play the same song and chart again

The combo voice (VOICEVOX / AivisSpeech) plays through `afplay`.

## What it connects to

beatcode itself is one Rust binary in your terminal. Everything around it just adds to the fun:
with none of it connected, you can still play the bundled charts in silence.

![What beatcode connects to: music (Spotify, YouTube Music), generative AI (OpenRouter, OpenAI, Google AI Studio), combo voices (VOICEVOX, AivisSpeech), GitHub (Gist, repositories), sharing (X, ranking) and AI agents (Claude Code, Codex)](https://raw.githubusercontent.com/yukihirop/beatcode/main/docs/images/architecture-en.png)

## Plugins

More languages (C, C#, CSS, HTML, JSON, Shell, TOML, YAML, Zig, Chinese prose) and AI providers (Ollama, Google AI Studio)
come as plugins, released together with beatcode:

```sh
beatcode plugins install        # list them
beatcode plugins install c zh   # install C and Chinese prose
beatcode plugins uninstall c
beatcode plugins                # check what is loaded
```

They go to `~/.local/share/beatcode/plugins/`.

## Uninstall

`/beatcode-teardown` in Claude Code or Codex removes the settings, history and caches beatcode keeps
(`~/.config/beatcode/`, `~/.cache/beatcode/`) and the plugins (`~/.local/share/beatcode/`). Then remove the command the way you installed it:

| Installed with | Remove with |
| --- | --- |
| Homebrew | `brew uninstall beatcode && brew untrust --formula yukihirop/beatcode/beatcode && brew untap yukihirop/beatcode` |
| npm | `npm uninstall -g beatcode` (the downloaded binary is in `~/.cache/beatcode/npm/`) |
| Install script | `rm ~/.local/bin/beatcode` |

---

## License

`beatcode` is proprietary software. All rights are reserved. You may install and run the
official binaries (from the Releases of yukihirop/beatcode, its Homebrew formula,
the npm package `beatcode`, or `beatcode plugins install`) for personal,
non-commercial use. Redistributing, publishing, sharing, selling, sublicensing,
modifying, reverse engineering, or providing it as part of a product or hosted
service is not permitted. See [LICENSE](https://github.com/yukihirop/beatcode/blob/main/LICENSE) for the complete terms.
