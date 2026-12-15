# CMCC · Cicori Media Creation Cloud 功能抢先预览本地版

中文 · [English](README_en.md)

Cicori Media Creation Cloud（CMCC）是 [Cicori Good Service（CGS）](https://ai.cicori.com/) 客户端的附加功能。[CGS CLI](https://github.com/CicoriOS/cgscli) 是在终端中使用 AI Agent 的命令行客户端。CMCC 为它和 [Oh My Pi（OMP）](https://github.com/can1357/oh-my-pi) 提供本地制谱、人声合成、钢琴渲染与混音工具。

本服务仍处于早期预览阶段，功能和成品质量可能与正式版有较大差异。此仓库只提供案例和分发说明，扩展通过 GitHub Packages 单独分发。

### 安装预览版

`1.0.0-preview.2` 已发布至 CicoriOS 私有 GitHub Packages，仅供组织内部使用。安装需要包读取权限、Bun、系统 `tar` 和一个宿主。在用户级 `~/.npmrc` 添加以下配置，将具有 `read:packages` 权限的 GitHub 经典个人访问令牌放在环境变量 `GITHUB_PACKAGES_TOKEN` 中，不要把令牌写进仓库。

```ini
@cicorios:registry=https://npm.pkg.github.com
//npm.pkg.github.com/:_authToken=${GITHUB_PACKAGES_TOKEN}
```

在固定的安装目录中运行以下命令。示例为 Linux x64；Windows x64、Apple 芯片 Mac、Intel Mac 请将命令中的 `linux-x64` 分别替换为 `win32-x64`、`darwin-arm64`、`darwin-x64`。按宿主选择一条 `link` 命令。

```sh
bun add @cicorios/cmcc-linux-x64@1.0.0-preview.2
cgs plugin link ./node_modules/@cicorios/cmcc-linux-x64
# 或使用 OMP：
omp plugin link ./node_modules/@cicorios/cmcc-linux-x64
```

重启宿主，输入 `/cmcc` 查看工具，使用 `/skill:cmcc-music` 开始创作。首次调用音频工具时会在本地解压 Python 并离线安装依赖。请保留安装目录。

## Agent 驱动的音乐改编与创作框架

以下两个案例记录了 GPT 6.3 Astra 在 [CGS](https://ai.cicori.com/) 中使用 `cmcc-music` 创作英文爵士歌曲《AI Baby》，以及把《原神》挪德卡莱主题曲的交响总谱改编成中文歌曲《月亮，回家吧》的过程。

# Figure 1. 音乐创作：AI Baby

<audio controls preload="none" src="examples/ai-baby/ai-baby.mp3"></audio>

[下载 MP3](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/ai-baby/ai-baby.mp3) · [查看谱面 · PDF (8 页)](examples/ai-baby/ai-baby.pdf) · [下载 PDF](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/ai-baby/ai-baby.pdf) · [下载 MusicXML](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/ai-baby/ai-baby.musicxml)

一个刚被 AI 抢走饭碗的歌手，转身向 AI 唱起了情歌。合成男声唱英文，伴奏只用一架钢琴。左手每拍走一个低音，右手用切分和弦接话。听到 1 分 02 秒，钢琴接过主唱，独奏八小节。

> AI baby, ain't love grand?  
> You took my job, now take my hand!  
> You get the checks, I get the blues.  
> Buy me a pair of walking shoes!

## 创作提示词与后续要求

> /skill:cmcc-music 创作一首有趣的Walking Bass爵士乐。带人声。歌词随意发挥，英文，歌词围绕主题“AI Baby”，谈论AI带来的失业和数据中心问题，参考Atom Bomb Baby的歌词。

用户随后补充了“乐器只有钢琴 你看着办”和“你应该先搜索这首曲子的歌词”。首次交付包含音频、歌词和 MIDI。用户追问“乐谱呢”，并指定“你给我MusicXML就好了”，Agent 才根据演奏 MIDI 补写总谱。

## GPT 6.3 Astra 运行记录

| 指标 | 结果 |
| --- | --- |
| 从创作提示到首次交付音频 | 14 分 56 秒 |
| 从创作提示到交付 MusicXML | 22 分 10 秒，含等待用户发送指令的 4 分 22 秒 |
| 平均生成速度 | 44.28 tokens/s（TPS） |
| 主模型生成用时 | 396.81 秒，输出 17,571 tokens |
| 本次任务钱包扣款 | 约 1.56 元人民币 |
| 工具调用 | 52 次，含 2 次失败 |

TPS 按主模型 42 次有计时数据的请求计算，扣除了等待首个 token 的时间。工具调用包括 `eval` 21 次、`todo` 13 次、`read` 9 次、`bash` 4 次、`web_search` 3 次和 `apply_patch` 2 次。

本次创作使用了旧版 `SKILL.md`。新版已增加创作要求，包括先完成可编辑的乐谱，再合成人声和伴奏。

### 模型调用与人民币扣款明细

账单覆盖从提交创作提示到补交乐谱的全过程。56 次模型请求均成功。输入、输出和缓存读取均以 token 为单位。

| 模型 | 推理强度 | 请求次数 | 输入 | 输出 | 缓存读取 | 扣款（元） |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| GPT 6.3 Astra | 44 次 high，2 次 low | 46 | 508,057 | 17,660 | 2,081,033 | 1.559535060 |
| Gemini 3.1 Flash Lite | 未记录 | 4 | 1,961 | 896 | 0 | 0.001876500 |
| DeepSeek V4.1 Flash | low | 6 | 1,669 | 491 | 2,176 | 0.001328126 |
| **合计** | | **56** | **511,687** | **19,047** | **2,083,209** | **1.562739686** |

## 谱面预览

全曲 68 小节，谱面标有 Swing 节奏、英文歌词、和弦及钢琴双手。可用 MuseScore 打开 MusicXML。首页和完整 PDF 由 Verovio 在会话结束后排版，耗时未计入上表。

[![AI Baby 首页，含英文人声旋律与钢琴伴奏](examples/ai-baby/preview.png)](examples/ai-baby/ai-baby.pdf)

# Figure 2. 音乐改编：原神·空月之歌 主题曲

<audio controls preload="none" src="examples/moonhome/moonhome.mp3"></audio>

[下载 MP3](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/moonhome/moonhome.mp3) · [查看谱面 · PDF (11 页)](examples/moonhome/moonhome.pdf) · [下载 PDF](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/moonhome/moonhome.pdf) · [下载 MusicXML](https://github.com/CicoriOS/CMCC-feature-local1st-preview-extension/raw/refs/heads/main/examples/moonhome/moonhome.musicxml)

原曲由李洋 / HOYO-MiX 创作。改编保留了原谱的 105 小节和末段转调，用两条合成女声演唱中文新词。间奏里，钢琴右手接过长笛与小提琴的旋律，左手保留大提琴的节奏。

> 月亮啊，别再流浪，  
> 我为你留一盏灯火，  
> 照你回家。

## 唯一的创作提示词

> 将这首歌改为中文版，允许搜索互联网并使用原神：空月之歌的所有主线故事，以了解创作意图。使用钢琴伴奏。

同一条消息附上了交响总谱的本地路径和 `/skill:cmcc-music`。没有追加创作要求。

## GPT 6.3 Astra 单次运行记录

| 指标 | 结果 |
| --- | --- |
| 从提交提示词到收到完整回复 | 约 13 分 39 秒 |
| 平均生成速度 | 44.88 tokens/s（TPS） |
| 主模型生成用时 | 409.16 秒，输出 18,365 tokens |
| 本次任务钱包扣款 | 约 1.35 元人民币 |
| 工具调用 | 45 次，含 5 次失败 |

总耗时包含联网检索、等待模型响应、制谱、合成与检查。TPS 按主模型 36 次有计时数据的请求计算，用总输出量除以扣除首 token 等待后的生成时间。

### 模型调用与人民币扣款明细

45 次模型请求均成功。下表按模型汇总，输入、输出和缓存读取均以 token 为单位。

| 模型 | 推理强度 | 请求次数 | 输入 | 输出 | 缓存读取 | 扣款（元） |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| GPT 6.3 Astra | 36 次 high，3 次 low | 39 | 402,478 | 18,409 | 2,286,793 | 1.347386560 |
| Gemini 3.1 Flash Lite | 未记录 | 5 | 4,526 | 2,359 | 0 | 0.004622000 |
| DeepSeek V4.1 Flash | low | 1 | 235 | 109 | 256 | 0.000241506 |
| **合计** | | **45** | **407,239** | **20,877** | **2,287,049** | **1.352250066** |

账单包含 3 次额外的 Astra 低推理强度请求，共输出 44 个 token。缓存写入、附加费和赠送余额抵扣均为零。模型请求和工具调用分别统计。

工具调用按 [CGS](https://ai.cicori.com/) 会话记录计数，包括 `eval` 27 次、`bash` 6 次、`todo` 5 次、`read` 4 次、`web_search` 2 次和 `wait` 1 次。脚本内部执行的命令不另计。

## 谱面预览

运行直接交付了 MP3 和 MusicXML。下方首页和完整 PDF 由 Verovio 从同一份 MusicXML 排版生成，排版时间未计入上表。用 MuseScore 或任何支持 MusicXML 的打谱软件都可以打开和编辑乐谱。

[![《月亮，回家吧》首页，含中文歌词、双女声和钢琴双手](examples/moonhome/preview.png)](examples/moonhome/moonhome.pdf)

## 打包分发骨架

在仓库根目录使用 Bun 和 tar 执行 `bun run pack`。生成的 `dist/CMCC-feature-local1st-preview-extension-skeleton.tar.gz` 包含中英文说明、两组示例文件、`package.json` 和打包脚本。打包过程无需访问产品仓库。

## 版权声明

CMCC、[CGS](https://ai.cicori.com/) 服务为 [Cicori Good Service](https://ai.cicori.com/) 的专有软件或云服务。保留所有权利。

《原神》《原神·空月之歌》及 HOYO-MiX 相关商标和知识产权归各自权利人所有。相关音乐材料仅用于展示、教学与研究，版权归原权利人所有。本项目与权利人无关联，也不代表其立场。

## 第三方依赖与版权

CMCC 的混音器依赖 [Pedalboard 0.9.26](https://pypi.org/project/pedalboard/0.9.26/) 进行音频读写、动态处理、混响和延迟处理。各平台预览包内含上游未经修改的 Python wheel，供离线安装。

Pedalboard © 2021–2026 Spotify AB，采用 [GNU GPL v3](https://www.gnu.org/licenses/gpl-3.0.html) 许可。[上游源码及第三方许可说明](https://github.com/spotify/pedalboard#license)。
