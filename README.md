# 明日方舟主线配置助手 · 0.1.0 预览

Windows x64 · MuMu 国内版 · 国服官服。主线单关预检与离线模型。**未完成游戏结算或豆包端实测**，请先只做配置。

### 交给豆包桌面执行端

> 请打开 https://github.com/morerketoko/ark-story-setup/tree/v0.1.0 ，按 README 的 Windows 安装命令下载、校验并打开首次设置，按 AGENT.md 引导我安装缺项、本人登录和填写进度与阵容，保存独立配置后只做预检，不开战、不训练。

### Windows 安装命令

用普通权限的 64 位 Windows PowerShell 执行下面一行。会下载本版程序、49 份离线参数和 MAA，启动可交互窗口。如需安装 MuMu 和游戏，请按窗口提示到官网操作。
```powershell
$f=Join-Path $env:TEMP 'ArkStory-0.1.0.ps1'; curl.exe -fL 'https://raw.githubusercontent.com/morerketoko/ark-story-setup/v0.1.0/install.ps1' -o $f; if($LASTEXITCODE -eq 0 -and (Get-FileHash $f).Hash -eq '85D408E890644E2E589A8A2E3DB535AA417D593A244D9344FCA4C19DB6104B5A'){powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $f}else{throw 'Download or SHA256 failed'}
```

[直接下载 ZIP](https://github.com/morerketoko/ark-story-setup/releases/download/v0.1.0/ArkStory.zip) · [新手一页](新手一页.txt) · [Agent 操作说明](AGENT.md) · [版本文件](https://github.com/morerketoko/ark-story-setup/releases/tag/v0.1.0)

ZIP SHA-256 为 `5440C002E02A567769853AFC7395A09176EADA3AEC735D3B46EF569537AB2BD4`。无法执行命令时完整解压后双击「首次设置」。安装目录为 `%LOCALAPPDATA%\ArkStory\app-0.1.0`。本机档案留在同级 profiles 文件夹。人工确认主线断点和练度。安装不要求 GitHub 登录。
