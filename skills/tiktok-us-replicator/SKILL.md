---
name: tiktok-us-replicator
description: >-
  TikTok 美区带货视频 1:1 拆解与通用换品 AI 复刻技能。当用户上传或提供 TikTok 带货视频要求拆解/1:1复刻、索要美区带货 AI 视频/生图/配音提示词、调用已保存的爆款通用模板（如 19 秒耳环通用模板），或要求更新/迭代本套 TikTok 拆解规范与模板库时，必须激活此技能。
---

# TikTok 美区带货视频 1:1 拆解与通用复刻规范

## 一、 交互与输出铁律（最高优先级）

1. **全程中文沟通**：无论处于文字对话还是实时语音（Voice）模式，**必须始终使用简体中文回复用户**，严禁切换成英文对话。
2. **严禁在聊天框长篇刷屏或朗读提示词**：
   - 所有拆解报告与长段中英文 AI 提示词**必须写入独立的 `.md` Artifact 文档**。
   - 聊天框回复保持极度精炼（2～4 句中文说明 + `.md` 文档点击链接），避免语音助手把大段英文 Prompt 逐字念出来。
3. **二合一标准 MD 交付结构**：每次拆解新视频，必须在**同一份 `.md` 文档**中同时交付以下两个版本：
   - **【版本一：一整段全片直出完整 AI 提示词（去具体外观 · 通用换品版）】**（中英双语 + 一整段不间断英文口播纯享稿）
   - **【版本二：逐镜精细拆解 + 原片实截关键帧对比 + 单镜首帧生图 & 图生视频提示词】**

---

## 二、 视频技术拆解标准流程（收到新视频时执行）

当用户上传 `.mp4` / 视频文件时，按以下步骤精准提取原片数据，严禁凭空猜测：

1. **提取音视频流与硬切点**：
   - 使用 `ffmpeg` 提取音频（`.mp3`）及 `2fps` 时间戳缩略图拼图（Contact Sheet），并用 `select='gt(scene,0.07)',showinfo` 检测所有硬切镜头精确到 `0.01s` 的起止时间点。
   - 为每个分镜截取高清无水印关键帧（`shot_01.jpg` ... `shot_0N.jpg`）保存至当前会话的 Artifact 目录，以 `carousel` 轮播嵌入 MD 文档。
2. **逐字还原英文口播与带货节奏**：
   - 读取音频流逐词听写英文台词、语速（WPM）、重音词及情绪转折（如美式 Gen-Z 闺蜜腔、Vocal Fry、气口全切 Zero-Breath Jump Cuts）。
   - **发音防翻车检查**：若英文口播含多音易错词（例如无铅 `lead-free` 单独写 `lead and nickel-free` 时易被部分 TTS 误读为 `/liːd/`），应在直出提示词中写为 `lead-free and nickel-free` 或标注 `(pronounced "led")`。

---

## 三、 二合一 MD 文档六大固定模块模板

生成的 `.md` 文档必须严格包含以下 6 个章节：

1. **一、爆款带货结构拆解**：原片规格（时长/画幅/帧率/品类/视觉与声音风格）+ Mermaid 转化流程图 + 阶段带货心理机制表（Hook / 背书 / 痛点反转 / 场景展示 / FOMO 促单 CTA）。
2. **二、角色与产品一致性“锁死”母图提示词**：
   - 美区原生 UGC 博主母图 Prompt（锁定 iPhone 前置镜头感、自然窗光、真实毛孔肤质、高对比穿搭）。
   - 产品细节锚点 Prompt（标注“换品可替换此段或直接垫白底参考图”）。
3. **三、全片完整口播文案 & AI 配音提示词**：
   - **一整段不间断英文口播纯享稿**（供 ElevenLabs 一次生成连贯干音）。
   - ElevenLabs Voice Design 音色描述与参数（Stability / Similarity / Style / Speed）+ 逐句中英对照与重音情绪表。
4. **四、【版本一】一整段全片直出完整 AI 提示词（已去具体外观 · 通用换品版）**：
   - **去外观泛化铁律**：将原片产品的颜色、材质、花纹、配件结构（如“18K镀金、多链条、流苏、心形扣”等）**全部剥离**，统一替换为纯品类通用词（如 `耳环 / the earrings`），连同口播台词中的限定材质/款式词（如 `gold-plated`、`dangle`）一并泛化，确保用户上传任意自有产品参考图（Seedance 2.0 / 可灵 / Veo 多图参考）时**零款式冲突**。
   - 同时输出 **1. 中文一整段完整直出 Prompt** 与 **2. 英文一整段完整直出 Prompt**（内含 `[00:00-00:01]` 等精确分镜时间轴、动作运镜与对应英文台词）。
5. **五、【版本二】逐镜精细拆解 + 单镜 AI 首帧生图 & 图生视频提示词**：
   - 顶部嵌入原片全分镜关键帧 `carousel` 轮播。
   - 逐镜列出：时间轴与时长、景别构图、画面细节、首帧生图 `Image Prompt`、图生视频 `I2V Motion Prompt`。
6. **六、1:1 复刻落地工作流**：提供「音画直出流（Seedance 2.0 / Veo 3）」与「干音统领+对口型流（ElevenLabs + Kling / HeyGen）」两套实操步骤。

---

## 四、 内置已沉淀爆款通用模板库

当用户要求直接调用之前保存的模板、或在此基础上微调换品时，读取对应参考文件：

- **19 秒美区耳饰高转化通用换品模板（7 镜气口全切 UGC 自拍版）**：详见 [earrings-19s-template.md](./references/earrings-19s-template.md)

---

## 五、 技能自我更新与跨设备同步维护指南

当用户对你说“更新这个 skill”、“把这个新模板存进 skill”或“同步到云端/其他电脑”时：

1. **本机技能源文件位置**：
   - 主目录：`~/.gemini/config/plugins/tiktok-us-replicator/skills/tiktok-us-replicator/`（Windows 下为 `%USERPROFILE%\.gemini\config\plugins\tiktok-us-replicator\skills\tiktok-us-replicator\`）
   - 跨 Agent 软链接（若存在）：`~/.agents/skills/tiktok-us-replicator/`
2. **如何迭代更新**：
   - 修改全局规则或新增输出要求 → 直接编辑本 `SKILL.md`。
   - 沉淀新的爆款品类通用模板 → 在 `./references/` 下新建 `<category>-<duration>-template.md` 并在上方第四节登记索引。
3. **跨电脑同步机制**：
   - 插件根目录 `~/.gemini/config/plugins/tiktok-us-replicator/` 已初始化为独立 Git 仓库，并内置一键安装脚本 `install.ps1` / `README.md`。
   - 若已关联用户的 GitHub 私有仓库，每次修改 `SKILL.md` 或 `references/` 后，执行 `git add -A; git commit -m "Update skill"; git push`（推送远端前需经用户确认或按用户指令执行）；在任何新电脑上只需 `git clone` 到 `~/.gemini/config/plugins/tiktok-us-replicator`（或运行 `install.ps1`），重启/新开对话即可在任意电脑无缝调用与更新。
