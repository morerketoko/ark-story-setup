# 明日方舟主线助手 · v0.3.5 自动配置预览

Windows x64，MuMu 国内版、国服官服。默认只配置和预检。本人登录，不把账号档案、日志、截图或阵容贴给任何助手。
若是纯软件测试或禁止连接设备，只看 [隔离验收](TEST.md)，不得运行正式安装命令。

### 给豆包「工作 → 本地电脑」的指令
> 请在 Windows 本地电脑按 https://github.com/morerketoko/ark-story-setup/tree/v0.3.5 的 README 执行正式安装命令，加 -LocalSetup -Profile StoryAuto，复用已有 MAA 和 MuMu，自动识别当前主线进度和干员，为游戏指向的下一关匹配作业、保存新档并预检，只按本轮回执汇报，不代登录、不开战、不训练。

本人发出上述指令即选择本次本机识别与新档保存。在以下命令的 -File $f 后追加 -LocalSetup（与 -Profile、-TargetStage 可同时使用）。不加则使用逐步确认。

### 正式安装命令
在普通权限 64 位 Windows PowerShell 执行一行。若下载被阻止，报告失败，不放宽系统安全设置。
```powershell
$f=Join-Path $env:TEMP 'ArkStory-0.3.5.ps1'; curl.exe -fL 'https://raw.githubusercontent.com/morerketoko/ark-story-setup/v0.3.5/install.ps1' -o $f; if($LASTEXITCODE -eq 0 -and (Get-FileHash $f).Hash -eq '6FD281E7FE925C8EE102C20EB28D01BCF748C3E2104606CE1B50F6A721D0B1AB'){powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $f}else{throw 'Download or SHA256 failed'}
```

1. [主线 Skill](skills/ark-story-portable/SKILL.md) 随包安装，先读它。优先检查指定路径、正在运行的进程、常见安装位置、桌面快捷方式和下载的官方 ZIP，核对核心与地图锁定值。不会遍历全盘。已有 MAA 可退出后使用，非标准位置可用当前进程环境变量 ARKSTORY_MAA 指定文件夹。版本不符则另装，不覆盖。离线依赖独立校验。
2. 没有 MuMu 或游戏时引导本人从 [MuMu](https://mumu.163.com/) 和 [明日方舟](https://ak.hypergryph.com/) 官网安装。开启本地 ADB，16:9 横屏，本人登录后停在游戏首页或干员列表。首页会尝试自动进入列表，使用 MAA 核心识别，无需打开 MAA 窗口。未指定目标时自动核对首页“当前”标记和终端进度。干员列表起步会先返回首页。自动查询关卡、匹配替代组，提示最低练度缺口，技能需在以后实战前本人核对。新档自动保存，同名旧档仍需确认。若超时，先核对本次状态，不重复开向导。第二个账号双击「新建档案」。
3. 已扫描不等于配置完成。以保存复检成功提示为准。支持地图可唯一定位且有匹配作业的数字主线普通关。目标是游戏当前推荐的主线节点，不会把关号加一。无法证明历史关卡是否全部通关，剧情、教学、分支或进度冲突时停下。技能、潜能、专精和模组不做自动确认。自动流程尚未完成所有界面主题的实机验证。失败可用「手动设置」。禁止默认开始战斗、养成或训练。

[直接下载](https://github.com/morerketoko/ark-story-setup/releases/download/v0.3.5/ArkStory.zip) · [新手一页](新手一页.txt) · [执行手册](AGENT.md) · [卫戍离线 Skill](skills/ark-stronghold-offline/SKILL.md) · [校验](SHA256SUMS.txt)

程序在 %LOCALAPPDATA%\ArkStory\app-0.3.5，个人资料在同级 profiles，卸载前请备份个人资料。


### 工作模式特别说明
禁止克隆仓库、截图、打开私人账号档案或用工具代替本人点同意。按指令在 -File $f 后追加 -LocalSetup -Profile StoryAuto。不要自行加 -TargetStage。仅当本人另行给出关号时使用该参数。首次运行通常需要几分钟，必须以本轮终端 PASS 或本轮 status-档案代号.json 中的 PASS / SAVED_AND_CHECKED 为准。若提示 WAITING，等待扫描或本人处理提示。遇 STOPPED 参照 AGENT.md，仅告知本人下一步。
