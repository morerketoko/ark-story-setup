# ArkStory 0.3.5 · Windows x64 · 预览

## 默认任务
只安装和预检。可执行本机命令时，按仓库 README 的固定版本安装命令运行。无法执行时指导用户下载 ZIP 解压后双击首次设置。无需管理员权限。不要代登、索取密码或上传档案。遇到阻止脚本的组织策略时停止。
自动安装范围为本工具、离线模型、MAA。缺 MuMu 或游戏时打开新手说明内官网，引导本人安装和登录。不后台启动训练、其他自动化或计划任务。

## 命令
在程序目录使用 Windows PowerShell 5.1，逐个执行。Auto 使用本机确认窗口，Setup 仅用于手动兜底。优先本人本机授权识别，关卡无法可靠读取才问目标，不能从前台包名推断登录身份。多档指定不同 Profile，重复设置同名档会覆盖。
```powershell
.\Story.ps1 -Mode Probe
.\Story.ps1 -Mode Auto -Profile friend1
.\Story.ps1 -Mode Check -Profile friend1
```
Auto 或 Setup 最后显示预检完成且档案已保存才报告成功。非零退出或无成功提示都不能算成功。只报告脱敏结果和下一步。无法复核时先检查页面和筛选。Auto 与 Setup 不开战。Check 仅复核已有档案。默认档为 default。
仅本人另行要求实战才运行 Start，同档同设备同作业，手动确认编队和单关。Stop 写全局停止标记，连接中可能延迟。未确认的战斗不可自动续跑。state 取 ready、unverified 或 cleared，最后一个来自本人确认。社区评价筛选和引擎结束都不能证明胜利。

## 离线卫戍模型
```powershell
.\Offline.ps1 -List
.\Offline.ps1 -Model round
.\Offline.ps1 -Model round -Demo
.\Offline.ps1 -Model round -InputFile .\values.json
.\Offline.ps1 -Model attribution-boss
```
无输入先返回特征顺序和维度。values.json 为同序数值数组，Demo 用零向量。round、independent、layout、ultimate 为回合与布局线性预测，seat 为单席 wave/boss 的 base/guide 版本，按 mean 和 scale 标准化，须已有原特征向量。routes 通过 -Variant plain 或 guided 选择。输出均为原始线性分值，未裁剪，不能直接当作概率。attribution 展示干员系数，economy 仅导出系数。共 49 个数据文件，含多版参数和对照组。另附卫戍 Bot 和模型，模拟引擎按需从上游校验下载。不包含私人训练器和原始样本。
主线使用独立封装的 MAA Copilot 单次执行和地图，作业按需取自 https://prts.maa.plus/ ，只接受相同内部关卡、有部署动作、至少 10 赞且评价充分、好评率至少 90% 的候选。只检查首批 50 条，不保证存在可用解。组内按顺序选首个匹配项。缺失要求须人核对。
依赖随各自官方条款提供。MAA 6.22.0 为独立下载的上游发行包，源代码及许可 https://github.com/MaaAssistantArknights/MaaAssistantArknights/tree/v6.22.0 。MuMu 和游戏均由本人自行安装。


## v0.3.5 的操作卡
先读 skills/ark-story-portable/SKILL.md。该文件可直接当操作规程，识别不了技能格式的助手也按顺序做。只需读文件，不默认更改全局技能或权限。换账号换档案，模拟器端口变化时仅对同一实例由本人确认重绑。
离线研究单独读 skills/ark-stronghold-offline/SKILL.md。Bot.ps1 Check 准备依赖，G10、Economy、Guide、Layout 各运行一局。安装时不运行模拟或训练。G10 采用固定的 29 模块顺序，econ7，首席对照用相同种子。包含 108 个策略、工具及实验模块源码、11 份相关模型和规则、独立的 49 份离线推理数据。存在功能重合，不能按文件数计算独立 Agent。其他组合仅供阅读研究，不要把所有模块一次性加载。G10 的种子 42、Economy 41、Guide 44、Layout 45 均跑到 13 轮，团队均未胜，不表示胜率。只在离线引擎模拟，不实控卫戍。
依赖为 Node.js v24.20.0 win-x64 和 https://github.com/sganggs/Stronghold-Protocol/tree/8c3c6696019b86a3c2340ff0382a557762913ea2 ，下载地址和 SHA-256 见 Bot.ps1。Bots 目录的模拟器适配模块按 GPL-3.0 提供源代码，参见 Bots/LICENSE。游戏、MAA、Node.js 和依赖保留各自许可。



## 正式安装验收
本人指令中选择 -LocalSetup 时，追加这一开关，本次本机识别和新档保存不再二次确认。普通模式仍逐步确认。脚本触发 Windows 对话框时只提醒本人，不代点。如果工作端提示超时，先等本次安装返回，禁止同时重跑。只核对 %LOCALAPPDATA%\ArkStory\status-档案名.json 中本次 run、updated、status、step、stage、source、job 与脱敏 diagnostic。仅本轮 PASS / SAVED_AND_CHECKED 表示完成。旧回执、文件存在、安装成功或 WAITING 均不能证明本轮配置通过。STOPPED 表示未完成。
- LOGIN_REQUIRED 或 CHECK_EMULATOR 只引导本人启动模拟器和登录。选择多开实例时填窗口给出的端口。不要猜。
- OPEN_ROSTER_FIRST_PAGE 请本人打开干员页、清空筛选并回到最左侧。BUSY 等其他控制任务结束。
- CANCELLED 停止，未经本人再次要求不复试。NETWORK 网络恢复后再执行。CHECK_TEAM 让本人在本机查看缺口。CHECK_STAGE 核对普通关编号。CHECK_CORE 核对兼容核心。NEEDS_REVIEW 报告脱敏 diagnostic，不读取私人资料。
- 安装检查不需要 Git。不要克隆仓库。升级后复用同一档案目录。新配置确认和复检后才统一写入 plan.json，覆盖前保留 plan.json.bak；两者包含私人信息，不得发给助手或发布。


WAITING 中 SCANNING 表示干员识别中，MATCHING 表示查作业中，等待而不干预。OPEN_ROSTER_FIRST_PAGE 时只请本人把干员列表移到最左端再按提示继续。READING_PROGRESS 与 CHECKING_TERMINAL 阶段等待脚本自动核对。不可根据 WAITING 宣称已完成。

## 自动识别入口
- 本人已登录并指定目标后，处于首页就复核页面，定位右侧干员入口并进入，已在列表则直接继续。无需启动 MAA 图形界面。进度 OPENING_LIST、SCANNING 和 MATCHING 期间等待本轮回执，勿并行重跑。
- 本机仅用内存画面检查顶部菜单，再由兼容的 MAA 核心执行 OperBox。只接受完成且非空的结果，首页预览、空结果、漏识别都不能当成未持有。若列表未识别，提示本人关闭筛选并回到列表第一列，先复查，勿索取整队、作业号或个人截图。
- 未指定关号时不传 -TargetStage。程序从干员列表或终端自动回到首页，复读“当前”区，再打开终端核对“进度”。HOME_TERMINAL 表示两处号码一致，HOME_MAP_TITLE 表示终端没有读到号码但首页两次读号且关名与地图一致。两处冲突会中止。EXPLICIT 表示本人指定目标。
- 仅按本机地图 code 唯一匹配普通主线地图，不从关号拼接内部编号，不选活动、最近作战、特殊难度或加一推算。确认关卡后返回首页，再扫描干员。游戏推荐节点不能证明历史关卡的三星结果。
