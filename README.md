# 外接显卡安全弹出/切换工具 (eGPU Safe Eject Tool)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Platform: Windows](https://img.shields.io/badge/Platform-Windows-blue.svg)](https://www.microsoft.com/windows)

专为 **外接显卡 (eGPU)** 玩家打造的 Windows 轻量级命令行工具。

在使用 OCuLink、Thunderbolt (雷电 3/4) 或 M.2 转接方案时，Windows 系统缺乏原生的“安全弹出”功能。直接热拔插极易导致系统蓝屏 (BSOD)、驱动死机或下次接入时设备无法识别。本工具通过一键“禁用/启用”独立显卡，完美模拟了类似 U盘 的“安全弹出”过程，保障硬件安全与系统稳定。

## 🌟 痛点解决与核心功能

- **安全的“热拔插”体验**: 拔除数据线前运行脚本禁用显卡，插上数据线后运行脚本启用显卡，告别蓝屏与黑屏重启。
- **智能防误触 (Safe Mode)**: 自动过滤 Intel/AMD 核心显卡 (iGPU)，只列出 NVIDIA / Radeon / Arc 独立显卡，防止误禁用核显导致主屏幕黑屏。
- **自动提权**: 运行自动请求 UAC 管理员权限，无需繁琐的右键操作。
- **纯粹稳定**: 全英文底层输出，兼容所有 Windows 语言版本，打包为 EXE 后绝无乱码。
- **轻量零依赖**: 单文件运行，无需常驻后台，不消耗任何系统资源。

## 🚀 快速开始

### 方案 A：使用编译后的免安装程序 (推荐)
1. 前往 [Releases](../../releases) 页面下载最新的 `GPU_Toggle.exe`。
2. 将其放置在桌面或任务栏，拔插外接显卡前双击运行，根据数字序号进行切换即可。

### 方案 B：运行原始脚本 (PowerShell)
1. 下载仓库中的 `GPUToggle.ps1`。
2. 右键点击文件，选择 **"使用 PowerShell 运行" (Run with PowerShell)**。
3. *(首次运行提示权限错误时)*，请以管理员身份打开 PowerShell 并执行：
   ```powershell
   Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
