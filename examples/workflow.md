# Example Workflow

1. 用 MCP / agent-reach 搜到目标小红书笔记，拿到：
   - `note_id`
   - `xsec_token`
   - 标题 / 作者 / 描述

2. 拼出可下载 URL：

```text
https://www.xiaohongshu.com/explore/<note_id>?xsec_token=<token>&xsec_source=pc_search
```

3. 下载视频：

```bash
bash scripts/download_xhs_video.sh "<url>" "$HOME/Documents/garytan/宇先生/Inbox/xhs-media"
```

4. 抽音频：

```bash
bash scripts/extract_audio.sh \
  "$HOME/Documents/garytan/宇先生/Inbox/xhs-media/video.mp4" \
  "$HOME/Documents/garytan/宇先生/Inbox/xhs-media/audio.mp3"
```

5. 转写：

```bash
bash scripts/transcribe_whisper_cpp.sh \
  "$HOME/Documents/garytan/宇先生/Inbox/xhs-media/audio.mp3" \
  "$HOME/Documents/garytan/宇先生/Inbox/xhs-media/transcripts/output" \
  "/Users/garytan/whisper-models/ggml-large-v3-turbo/ggml-large-v3-turbo.bin" \
  zh
```

6. 把原始转写 + 技巧总结整理进 Obsidian。
