# 明日方舟主线助手 · v0.3.1 自动配置预览

Windows x64，MuMu 国内版、国服官服。默认只配置和预检。本人操作登录与同意，不把账号档案、日志、截图或阵容贴给任何助手。
若是纯软件测试或禁止连接设备，只看 [隔离验收](TEST.md)，不得运行正式安装命令。

### 给豆包「工作 → 本地电脑」的指令
> 请在 Windows 本地电脑打开 https://github.com/morerketoko/ark-story-setup/tree/v0.3.1 ，按 README 只执行一次正式安装命令，帮我复用已有依赖、识别模拟器、自动匹配干员和作业，保存并预检。需要登录、确认授权和目标时让我本人在电脑上操作，等本轮 PASS 再汇报；不读私人档案，不上传截图，不开战、不训练、不养成。

### 正式安装命令
在普通权限 64 位 Windows PowerShell 执行一行。若下载被阻止，报告失败，不放宽系统安全设置。
```powershell
$f=Join-Path $env:TEMP 'ArkStory-0.3.1.ps1'; curl.exe -fL 'https://raw.githubusercontent.com/morerketoko/ark-story-setup/v0.3.1/install.ps1' -o $f; if($LASTEXITCODE -eq 0 -and (Get-FileHash $f).Hash -eq '8F5207B40EC534197B17F1416DB26048D9F390D25721B5BAAF8A01A5669D7AC6'){powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File $f}else{throw 'Download or SHA256 failed'}
```

1. [主线 Skill](skills/ark-story-portable/SKILL.md) 随包安装，先读它。优先检查指定路径、正在运行的进程、常见安装位置、桌面快捷方式和下载的官方 ZIP，核对核心与地图锁定值。不会遍历全盘。已有 MAA 可退出后使用，非标准位置可用当前进程环境变量 ARKSTORY_MAA 指定文件夹。版本不符则另装，不覆盖。离线依赖独立校验。
2. 没有 MuMu 或游戏时引导本人从 [MuMu](https://mumu.163.com/) 和 [明日方舟](https://ak.hypergryph.com/) 官网安装。开启本地 ADB，16:9 横屏，本人登录并停在首页。让本人在本机同意读取干员列表。自动查询关卡、匹配替代组，提示最低练度缺口，最后由本人核实技能和目标。正式命令等待本机确认窗口，用户自行决定。若超时，先核对本次状态，不重复开向导。第二个账号双击「新建档案」。
3. 已扫描不等于配置完成。以保存复检成功提示为准。当前仅支持第 1 至 9 章有合适作业的数字普通关，首页提示不保证下一关，超范围或不清楚时需确认关卡。技能、潜能、专精和模组不做自动确认。自动流程尚未完成所有界面主题的实机验证。失败可用「手动设置」。禁止默认开始战斗、养成或训练。

[直接下载](https://github.com/morerketoko/ark-story-setup/releases/download/v0.3.1/ArkStory.zip) · [新手一页](新手一页.txt) · [执行手册](AGENT.md) · [卫戍离线 Skill](skills/ark-stronghold-offline/SKILL.md) · [校验](SHA256SUMS.txt)

程序在 %LOCALAPPDATA%\ArkStory\app-0.3.1，个人资料在同级 profiles，卸载前请备份个人资料。


### 工作模式特别说明
禁止克隆仓库、截图、打开私人账号档案或用工具代替本人点同意。要使用独立档案或指定目标，只在上述命令的 -File $f 后追加 -Profile 档案代号 -TargetStage 关卡号。缺少关卡号时会先尝试识别。首次运行通常需要几分钟，必须以本轮终端 PASS 或本轮 status-档案代号.json 中的 PASS / SAVED_AND_CHECKED 为准。若提示 WAITING，等本机确认。遇 STOPPED 参照 AGENT.md，仅告知本人下一步。
