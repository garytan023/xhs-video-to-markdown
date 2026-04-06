# xhs-video-to-markdown

把小红书视频变成可沉淀的 Markdown / Obsidian 笔记。

这套工具的真实链路不是单一下载器，而是分工明确：

- **MCP / agent-reach**：搜索笔记、拿 `note_id` / `xsec_token` / 标题 / 描述等元数据
- **yt-dlp**：真正下载视频
- **ffmpeg**：抽取音频
- **whisper.cpp**：本地转写
- **formatter**：生成 Obsidian 友好的 Markdown

一句话：

> 小红书：MCP 负责找，yt-dlp 负责下，whisper.cpp 负责转。

## 当前状态

这是第一版可用工具包，包含：

- 可复用 shell 脚本
- 一个 OpenClaw skill
- Markdown 输出约定
- 模型/路径/常见坑说明

## 目录结构

```text
xhs-video-to-markdown/
├── README.md
├── scripts/
│   ├── download_xhs_video.sh
│   ├── extract_audio.sh
│   └── transcribe_whisper_cpp.sh
├── skill/
│   └── xiaohongshu-video-to-markdown/
│       └── SKILL.md
└── examples/
    └── workflow.md
```

## 依赖

需要本机已安装：

- `yt-dlp`
- `ffmpeg`
- `whisper.cpp` (`whisper-cli`)

当前作者机器上已确认可执行路径：

- `yt-dlp`
- `ffmpeg`
- `/opt/homebrew/bin/whisper-cli`

## whisper.cpp 模型

至少准备一个 ggml 模型，例如：

- `/Users/garytan/whisper-models/ggml-large-v3-turbo/ggml-large-v3-turbo.bin`
- `/Users/garytan/.whisper/ggml-medium.bin`
- `/Users/garytan/.whisper/ggml-base.bin`

建议优先级：

1. `large-v3-turbo`
2. `medium`
3. `base`

## 用法

### 1. 下载视频

```bash
bash scripts/download_xhs_video.sh \
  "https://www.xiaohongshu.com/explore/<note_id>?xsec_token=..." \
  "$HOME/Documents/garytan/宇先生/Inbox/xhs-media"
```

### 2. 抽音频

```bash
bash scripts/extract_audio.sh \
  "/path/to/video.mp4" \
  "/path/to/output.mp3"
```

### 3. 转写

```bash
bash scripts/transcribe_whisper_cpp.sh \
  "/path/to/audio.mp3" \
  "/path/to/output-prefix" \
  "/Users/garytan/whisper-models/ggml-large-v3-turbo/ggml-large-v3-turbo.bin" \
  zh
```

## 常见坑

### 1. 不要把 xiaohongshu-mcp 当下载器
它更适合拿详情和元数据，不适合承诺稳定下载视频。

### 2. `whisper` 不等于 `whisper.cpp`
如果系统报：

```bash
whisper: command not found
```

不代表没有 ASR，可能只是你装的是 `whisper.cpp`，命令要改成：

```bash
/opt/homebrew/bin/whisper-cli
```

### 3. MCP 详情接口可能被评论加载拖挂
如果 `get_feed_detail` 因评论区滚动崩掉，先关闭评论加载，只拿主内容。

### 4. cookie 问题优先级没那么高
先试：

```bash
yt-dlp --cookies-from-browser chrome <url>
```

很多时候直接能下，不要一开始就死磕 cookie 文件。

## OpenClaw Skill

仓库里附了一个 skill 版本，便于在 OpenClaw / agent 工作流里直接调用同一套规则。

路径：

```text
skill/xiaohongshu-video-to-markdown/SKILL.md
```

## License

MIT
