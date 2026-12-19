# 明日方舟主线助手 · v0.3.0 自动配置预览

Windows x64，MuMu 国内版、国服官服。默认只配置和预检。本人操作登录与同意，不把账号档案、日志、截图或阵容贴给任何助手。
若是纯软件测试或禁止连接设备，只看 [隔离验收](TEST.md)，不得运行正式安装命令。

### 给豆包「工作 → 本地电脑」的指令
> 请在 Windows 本地电脑的工作模式打开 https://github.com/morerketoko/ark-story-setup/tree/v0.3.0 ，执行 README 的正式安装命令，按主线 Skill 优先复用已有依赖，帮我自动识别进度与干员、搜索关卡作业和替代阵容、保存独立配置并复检；登录和本机授权确认由我完成，识别不清只问缺项，不上传账号资料，不开战、不训练、不养成。

### 正式安装命令
在普通权限 64 位 Windows PowerShell 执行一行。若下载被阻止，报告失败，不放宽系统安全设置。
```powershell
$f=Join-Path $env:TEMP 'ArkStory-0.3.0.ps1'; curl.exe -fL 'https://raw.githubusercontent.com/morerketoko/ark-story-setup/v0.3.0/install.ps1' -o $f; if($LASTEXITCODE -eq 0 -and (Get-FileHash $f).Hash -eq '55185D08BD2D8F5B3A5A6B99EE77AD5BC3DFB1BCA85CEB84B0164F42F428FC63'){powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $f}else{throw 'Download or SHA256 failed'}
```

1. [主线 Skill](skills/ark-story-portable/SKILL.md) 随包安装，先读它。优先检查指定路径、正在运行的进程、常见安装位置、桌面快捷方式和下载的官方 ZIP，核对核心与地图锁定值。不会遍历全盘。已有 MAA 可退出后使用，非标准位置可用当前进程环境变量 ARKSTORY_MAA 指定文件夹。版本不符则另装，不覆盖。离线依赖独立校验。
2. 没有 MuMu 或游戏时引导本人从 [MuMu](https://mumu.163.com/) 和 [明日方舟](https://ak.hypergryph.com/) 官网安装。开启本地 ADB，16:9 横屏，本人登录并停在首页。让本人在本机同意读取干员列表。自动查询关卡、匹配替代组，提示最低练度缺口，最后由本人核实技能和目标。若工作端隐藏交互窗口，双击安装目录的「首次设置」，避免同时开启两个向导。
3. 已扫描不等于配置完成。以保存复检成功提示为准。当前仅支持第 1 至 9 章有合适作业的数字普通关，首页提示不保证下一关，超范围或不清楚时需确认关卡。技能、潜能、专精和模组不做自动确认。自动流程尚未完成所有界面主题的实机验证。失败可用「手动设置」。禁止默认开始战斗、养成或训练。

[直接下载](https://github.com/morerketoko/ark-story-setup/releases/download/v0.3.0/ArkStory.zip) · [新手一页](新手一页.txt) · [执行手册](AGENT.md) · [卫戍离线 Skill](skills/ark-stronghold-offline/SKILL.md) · [校验](SHA256SUMS.txt)

程序在 %LOCALAPPDATA%\ArkStory\app-0.3.0，个人资料在同级 profiles，卸载前请备份个人资料。
