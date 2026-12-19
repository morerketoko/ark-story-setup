# 明日方舟主线助手 · v0.2.0

Windows 10/11 x64、MuMu 国内版、国服官服。只配置，不自动开战。自动下载 MAA 和卫戍离线依赖，需要联网，建议预留 3 GB。无需 Git 或 GitHub 账号。

### 转发给桌面豆包的任务模式
> 请在这台 Windows 电脑上打开 https://github.com/morerketoko/ark-story-setup/tree/v0.2.0 ，直接执行 README 的一键安装命令，按里面的主线 Skill 帮我配好明日方舟和离线 Bot，识别 MuMu，缺什么就一步步提示我安装、本人登录和填写进度阵容，直到保存我的配置并预检通过，不开战、不训练。

### 一键安装命令
用当前用户的 64 位 Windows PowerShell 运行下面一行。执行端先下载校验，不要只复述步骤。安装完成会打开本机向导，让本人操作。窗口尚未完成时不要报告配置成功。
```powershell
$f=Join-Path $env:TEMP 'ArkStory-0.2.0.ps1'; curl.exe -fL 'https://raw.githubusercontent.com/morerketoko/ark-story-setup/v0.2.0/install.ps1' -o $f; if($LASTEXITCODE -eq 0 -and (Get-FileHash $f).Hash -eq '298BCB292400D2BD097E4ED4B2BA01749CF5655BC3444A7B2927A7CA7B614846'){powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $f}else{throw 'Download or SHA256 failed'}
```

### 执行端接着做什么
1. 阅读[主线 Skill](skills/ark-story-portable/SKILL.md) 和 [Agent 手册](AGENT.md)。技能随程序本地安装，可以直接读，不必改全局设置。离线研究看[卫戍 Skill](skills/ark-stronghold-offline/SKILL.md)。
2. 未装 MuMu 或游戏，指导本人从[MuMu 官网](https://mumu.163.com/)和[明日方舟官网](https://ak.hypergryph.com/)安装。用 MuMu 自带 ADB 36.0.0，本人登录并打开待打普通关。进度与阵容由本人确认填写，避免把私人资料发给助手。
3. 看到已保存和预检完成再报告成功。程序在 `%LOCALAPPDATA%\ArkStory\app-0.2.0`，档案在同级 profiles。依赖不全时说明哪项缺失，别跳过校验。首次配置不运行模拟、训练、批刷或收费操作。

[直接下载 ZIP](https://github.com/morerketoko/ark-story-setup/releases/download/v0.2.0/ArkStory.zip) · [新手一页](新手一页.txt) · [校验](SHA256SUMS.txt) · [文件清单](MANIFEST.sha256)

无法执行命令时，完整解压 ZIP 后双击「首次设置」。单关范围为第 1 至 9 章有合适社区作业的数字普通关。实机抽验 1-7 三星复打，未验证所有关卡或无人值守首通。卫戍为离线模拟。豆包不同版本的本机权限有差异，尚未完成豆包端全流程验证。
