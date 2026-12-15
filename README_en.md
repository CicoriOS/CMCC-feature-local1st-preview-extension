# CMCC · Cicori Media Creation Cloud local preview

[中文](README.md) · English

Cicori Media Creation Cloud (CMCC) is an add-on for [Cicori Good Service (CGS)](https://ai.cicori.com/). [CGS CLI](https://github.com/CicoriOS/cgscli) runs AI agents in the terminal. CMCC provides local notation, vocal synthesis, piano rendering and mixing tools for [CGS CLI](https://github.com/CicoriOS/cgscli) and [Oh My Pi (OMP)](https://github.com/can1357/oh-my-pi). Features and output quality may change before release.

This repository contains examples and distribution instructions. The extension is distributed separately through GitHub Packages.

### Install the preview

`1.0.0-preview.2` is available through private GitHub Packages for internal use at CicoriOS only. Installation requires package read access, Bun, system `tar` and one host. Add these lines to your user-level `~/.npmrc`. Set `GITHUB_PACKAGES_TOKEN` in your environment to a GitHub personal access token (classic) with `read:packages`. Keep the token out of the repository.

```ini
@cicorios:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=${GITHUB_PACKAGES_TOKEN}
```

Run these commands in a permanent installation directory. For Windows x64, Apple Silicon or Intel Macs, replace `linux-x64` throughout with `win32-x64`, `darwin-arm64` or `darwin-x64`, respectively. Choose one `link` command for your host.

```sh
bun add @cicorios/cmcc-linux-x64@1.0.0-preview.2
cgs plugin link ./node_modules/@cicorios/cmcc-linux-x64
# Or, for OMP:
omp plugin link ./node_modules/@cicorios/cmcc-linux-x64
```

Restart the host. Enter `/cmcc` to list tools or `/skill:cmcc-music` to start composing. The first audio tool invocation extracts Python and installs dependencies offline. Keep the linked directory in place.

## Agent-driven composition and arrangement

These examples show how GPT 6.3 Astra used `cmcc-music` in [CGS](https://ai.cicori.com/) to write an English swing song and arrange the Nod-Krai main theme from *Genshin Impact* for Mandarin vocals and piano.

# Figure 1. Original song · AI Baby

<audio controls preload="none" src="examples/ai-baby/ai-baby.mp3"></audio>

[Download MP3](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/ai-baby/ai-baby.mp3) · [View score · PDF (8 pages)](examples/ai-baby/ai-baby.pdf) · [Download PDF](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/ai-baby/ai-baby.pdf) · [Download MusicXML](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/ai-baby/ai-baby.musicxml)

A singer loses his job to AI and sings it a love song. A single piano backs the synthesized male vocal. The left hand walks the bass line while the right hand answers the singer with syncopated chords. At 1:02, the piano takes an eight-bar solo.

> AI baby, ain't love grand?  
> You took my job, now take my hand!  
> You get the checks, I get the blues.  
> Buy me a pair of walking shoes!

## Creative prompt and follow-ups

> /skill:cmcc-music 创作一首有趣的Walking Bass爵士乐。带人声。歌词随意发挥，英文，歌词围绕主题“AI Baby”，谈论AI带来的失业和数据中心问题，参考Atom Bomb Baby的歌词。

In English, “Write a playful jazz song with walking bass and vocals. Have fun with the English lyrics. Use ‘AI Baby’ as the theme, touch on job losses and data center issues caused by AI, and take inspiration from the lyrics of ‘Atom Bomb Baby’.”

The user then specified piano as the only instrument and asked the agent to look up the reference lyrics first. The first delivery included audio, lyrics and MIDI. When the user asked for the score and specified MusicXML, the agent transcribed the performance MIDI into notation.

## GPT 6.3 Astra run

| Metric | Result |
| --- | --- |
| Creative prompt to first audio delivery | 14 min 56 s |
| Creative prompt to MusicXML delivery | 22 min 10 s, including 4 min 22 s awaiting the follow-up |
| Average generation speed | 44.28 tokens/s (TPS) |
| Main model generation time | 396.81 s for 17,571 output tokens |
| Wallet charge for the run | Approximately CNY 1.56 |
| Tool calls | 52, including 2 failed calls |

TPS covers 42 timed main-model requests and excludes the wait for each first token. [CGS](https://ai.cicori.com/) logged 21 `eval`, 13 `todo`, 9 `read`, 4 `bash`, 3 `web_search` and 2 `apply_patch` calls.

This run used an earlier version of `SKILL.md`. The updated instructions now call for completing an editable score before synthesizing vocals and accompaniment.

### Model requests and charges in Chinese yuan

Billing covers the full interval from the creative prompt through score delivery. All 56 model requests succeeded. Input, output and cache reads are measured in tokens.

| Model | Reasoning effort | Requests | Input | Output | Cache reads | Charge (CNY) |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| GPT 6.3 Astra | 44 high, 2 low | 46 | 508,057 | 17,660 | 2,081,033 | 1.559535060 |
| Gemini 3.1 Flash Lite | Unspecified | 4 | 1,961 | 896 | 0 | 0.001876500 |
| DeepSeek V4.1 Flash | low | 6 | 1,669 | 491 | 2,176 | 0.001328126 |
| **Total** | | **56** | **511,687** | **19,047** | **2,083,209** | **1.562739686** |

## Score preview

The 68-bar score includes swing markings, English lyrics, chord symbols and both piano hands. Open the MusicXML in MuseScore to edit it. Verovio rendered the preview and PDF after the session, outside the timed run.

[![First page of AI Baby with vocal melody and piano](examples/ai-baby/preview.png)](examples/ai-baby/ai-baby.pdf)

# Figure 2. Arrangement · Moon, Come Home · 月亮，回家吧

<audio controls preload="none" src="examples/moonhome/moonhome.mp3"></audio>

[Download MP3](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/moonhome/moonhome.mp3) · [View score · PDF (11 pages)](examples/moonhome/moonhome.pdf) · [Download PDF](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/moonhome/moonhome.pdf) · [Download MusicXML](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/moonhome/moonhome.musicxml)

The arrangement retains all 105 measures and the final key change of the original by Yang Li / HOYO-MiX. Two synthesized female voices sing new Chinese lyrics. During the interlude, the pianist’s right hand takes over the flute and violin melodies while the left hand keeps the cello rhythm.

> Moon, wander no more.  
> I’ll leave a light on for you  
> to guide you home.

## The only creative prompt

> 将这首歌改为中文版，允许搜索互联网并使用原神：空月之歌的所有主线故事，以了解创作意图。使用钢琴伴奏。

In English, “Make a Chinese version of this song. You may search the web and draw on the entire main storyline of *Genshin Impact: Song of the Welkin Moon* to understand the creative intent. Use piano accompaniment.”

The same message included the local path to the orchestral `.mxl` score and `/skill:cmcc-music`. There were no further creative instructions.

## GPT 6.3 Astra run

| Metric | Result |
| --- | --- |
| Prompt submission to completed reply | About 13 min 39 s |
| Average generation speed | 44.88 tokens/s (TPS) |
| Main model generation time | 409.16 s for 18,365 output tokens |
| Wallet charge for the run | Approximately CNY 1.35 |
| Tool calls | 45, including 5 failed calls |

Elapsed time includes web research, model response delays, notation, synthesis and checks. TPS divides total output tokens by generation time across 36 timed main-model requests, excluding the wait for each first token.

### Model requests and charges in Chinese yuan

All 45 model requests succeeded. Input, output and cache reads are measured in tokens.

| Model | Reasoning effort | Requests | Input | Output | Cache reads | Charge (CNY) |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| GPT 6.3 Astra | 36 high, 3 low | 39 | 402,478 | 18,409 | 2,286,793 | 1.347386560 |
| Gemini 3.1 Flash Lite | Unspecified | 5 | 4,526 | 2,359 | 0 | 0.004622000 |
| DeepSeek V4.1 Flash | low | 1 | 235 | 109 | 256 | 0.000241506 |
| **Total** | | **45** | **407,239** | **20,877** | **2,287,049** | **1.352250066** |

The bill includes three additional low-effort Astra requests that produced 44 tokens in total. Cache writes, surcharges and bonus deductions were zero. Model requests and tool calls are counted separately.

[CGS](https://ai.cicori.com/) logged 27 `eval`, 6 `bash`, 5 `todo`, 4 `read`, 2 `web_search` and 1 `wait` call. Commands launched within scripts are counted only as part of the enclosing call.

## Score preview

The run delivered the MP3 and MusicXML. Verovio rendered the first page below and the full PDF from that MusicXML afterwards. The timing above excludes this rendering step. Open the score in MuseScore or any notation editor that supports MusicXML.

[![First page of Moon, Come Home with Chinese lyrics, two vocal lines and piano](examples/moonhome/preview.png)](examples/moonhome/moonhome.pdf)

## Packaging the distribution skeleton

With Bun and tar installed, run `bun run pack` from the repository root. The resulting `dist/CMCC-feature-local1st-preview-extension-skeleton.tar.gz` contains both READMEs, both sets of example files, `package.json` and the packaging script. Packaging requires no access to the product repository.

## Copyright

CMCC and [CGS](https://ai.cicori.com/) are proprietary software or cloud services of [Cicori Good Service](https://ai.cicori.com/). All rights reserved.

Trademarks and intellectual property associated with *Genshin Impact*, *Song of the Welkin Moon* and HOYO-MiX belong to their respective owners. The related music is presented for demonstration, education and research. Copyright remains with the rights holders. This project is unaffiliated with them and does not represent their views.

## Third-party dependencies and copyright

The CMCC mixer uses [Pedalboard 0.9.26](https://pypi.org/project/pedalboard/0.9.26/) for audio I/O, dynamics processing, reverb and delay. Each platform preview includes the unmodified upstream Python wheel for offline installation.

Pedalboard © 2021–2026 Spotify AB. Licensed under the [GNU GPL v3](https://www.gnu.org/licenses/gpl-3.0.html). [Upstream source and third-party license notices](https://github.com/spotify/pedalboard#license).
