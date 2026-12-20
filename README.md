# TikTok 美区带货 1:1 拆解与复刻 Skill (`tiktok-us-replicator`)

这套插件/技能包专为 **TikTok 美区带货视频 1:1 拆解与通用换品 AI 复刻** 定制，内置：
- **二合一 MD 交付规范**（同时输出「一整段全片直出通用换品提示词」+「逐镜关键帧拆解与单镜生图/生视频提示词」）
- **19 秒美区耳饰爆款通用换品模板**（`skills/tiktok-us-replicator/references/earrings-19s-template.md`）

## 如何在其他电脑上安装与同步

> **重要说明**：Antigravity 的自定义 Skill/Plugin 存放在电脑本地目录，不会仅靠登录账号自动跨电脑同步。通过 **GitHub 私有仓库** 即可在任意电脑间一键同步与随时更新：

### 在新电脑首次安装（Windows PowerShell 一行命令）
```powershell
git clone https://github.com/a44513372-a11y/tiktok-us-replicator.git "$HOME\.gemini\config\plugins\tiktok-us-replicator"
```
（Mac / Linux 终端命令：`git clone https://github.com/a44513372-a11y/tiktok-us-replicator.git ~/.gemini/config/plugins/tiktok-us-replicator`）

### 在其他电脑拉取最新更新
直接对 AI 说：**“帮我把 tiktok-us-replicator skill 从 GitHub 拉取最新更新”**，或在终端执行：
```powershell
git -C "$HOME\.gemini\config\plugins\tiktok-us-replicator" pull
```

### 日常调用与更新方式
- **直接调用拆解**：“用 TikTok 美区复刻 skill 拆解这条视频”
- **调出通用模板**：“调出 19 秒美区耳环通用提示词模板，帮我换成项链/墨镜”
- **随时迭代更新**：“更新我的 TikTok 美区复刻 skill，加上 XXX 规则并同步到 GitHub”
