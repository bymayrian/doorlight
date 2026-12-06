# 哆来 · Doorlight

**中文** | [English](#english)

**哆来（Doorlight）** 是一款**老年人 AI 陪伴硬件**，旨在让老人更容易、更无压力地主动联系家人（本仓库为其三端实时语音交互演示）。

在同一画面中完整模拟 **奶奶家的「哆来」设备屏**、**爸爸 / 大女儿的手机** 与 **小宝的儿童手表** 三端联动：跟着底部引导或直接开口唤醒“哆来”，即可体验老人与家人之间低门槛、无压力的日常联系。

## 画面与交互亮点

| 区域 / 能力 | 说明 |
| --- | --- |
| **三端同屏联动** | 左：奶奶家的哆来设备 · 中：家人手机 · 右：孙辈儿童手表；触发跨端消息时实时展示设备间联动反馈 |
| **真实语音对话** | 开启浏览器麦克风后可直接开口对哆来说话（需联网使用 Chrome / Edge 语音识别），哆来采用离线语音合成回应 |
| **免按键唤醒与打断** | 开启「免按键对话」后可持续监听：先叫“哆来”再说出需求，支持在播报中途自然打断 |
| **引导与自由双模式** | 既有带高亮气泡与字幕的步骤引导（支持一键「帮我点」路演演示），也可在右下角自由切换说话人（奶奶 / 护工） |

## 本地运行方式

1. 克隆或下载本仓库到本地：
   ```sh
   git clone https://github.com/bymayrian/doorlight.git
   ```
2. 打开 `哆来演示/` 目录：
   - **Windows**：双击 `双击启动演示.bat`，会自动通过系统自带 PowerShell 启动本机轻量服务（`http://localhost:17865`）并弹出无地址栏演示窗口，麦克风只需首次授权一次；关闭窗口约 90 秒后服务自动退出。
   - **macOS / 其他系统**：在 `哆来演示/` 目录下运行 `python3 -m http.server 17865` 并用 Chrome / Edge 打开 `http://localhost:17865`（或直接用浏览器打开 `哆来演示/index.html`）。
3. 进入页面后按 `F` 可切换全屏演示。

### 常用快捷键

- `→` / `空格`：自动完成当前引导步骤（适合单人路演）
- `M`：说话环节开始 / 停止监听麦克风
- `F`：全屏切换

## 创作者

作者：**Mayrian**、**姚小姚**

---

<a id="english"></a>

## English

**Doorlight (哆来)** is an **AI companion hardware product for seniors** designed to help older adults stay effortlessly connected with their family (this repository contains its interactive 3-screen voice demo).

On a single canvas, the demo simulates real-time interactions across **three connected devices**:
- **Left — Doorlight Home Device** (Grandma's living room)
- **Center — Family Smartphone** (Son / Daughter)
- **Right — Kids' Smartwatch** (Grandchild)

### Key Features

- **Guided & Free-Play Modes**: Step-by-step spotlight walkthrough with frosted-glass captions, plus an open sandbox mode where you can speak as Grandma or a caregiver.
- **Live Voice Interaction**: Grant microphone access in Chrome or Edge to speak directly to Doorlight, including hands-free `"Doorlight"` wake-word mode and barge-in interruption, paired with offline synthesized voice responses.
- **Roadshow-Ready Controls**: Press `Space` / `→` to auto-advance any step, `M` to toggle the mic, and `F` for fullscreen presentation.

### Running Locally

```sh
git clone https://github.com/bymayrian/doorlight.git
cd "doorlight/哆来演示"
python3 -m http.server 17865
```

Then open `http://localhost:17865` in **Chrome** or **Edge** (on Windows, you can simply double-click `双击启动演示.bat` with zero setup).

### Credits

Created by **Mayrian** & **Yao Xiaoyao (姚小姚)**.
