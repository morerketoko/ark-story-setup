# ArkStory 0.1.0 · Windows x64 · 预览

## 默认任务
只安装和预检。可执行本机命令时，按仓库 README 的固定版本安装命令运行。无法执行时指导用户下载 ZIP 解压后双击首次设置。无需管理员权限。不要代登、索取密码或上传档案。遇到阻止脚本的组织策略时停止。
自动安装范围为本工具、离线模型、MAA。缺 MuMu 或游戏时打开新手说明内官网，引导本人安装和登录。不后台启动训练、其他自动化或计划任务。

## 命令
在程序目录使用 Windows PowerShell 5.1，逐个执行。Setup 需要交互窗口。用户只提供当前待打关卡和自有阵容，不能从前台包名推断登录身份。多档指定不同 Profile，重复设置同名档会覆盖。
```powershell
.\Story.ps1 -Mode Probe
.\Story.ps1 -Mode Setup -Profile friend1
.\Story.ps1 -Mode Check -Profile friend1
```
Setup 最后显示预检完成且档案已保存才报告成功。非零退出或无成功提示都不能算成功。报告设备、关卡、推荐阵容、待本人操作项。未检测进度或阵容时只能引导填写。Setup 不开战。Check 仅复核已有档案。默认档为 default。
仅本人另行要求实战才运行 Start，同档同设备同作业，手动确认编队和单关。Stop 写全局停止标记，连接中可能延迟。未确认的战斗不可自动续跑。state 取 ready、unverified 或 cleared，最后一个来自本人确认。社区评价筛选和引擎结束都不能证明胜利。

## 离线卫戍模型
```powershell
.\Offline.ps1 -List
.\Offline.ps1 -Model round
.\Offline.ps1 -Model round -Demo
.\Offline.ps1 -Model round -InputFile .\values.json
.\Offline.ps1 -Model attribution-boss
```
无输入先返回特征顺序和维度。values.json 为同序数值数组，Demo 用零向量。round、independent、layout、ultimate 为回合与布局线性预测，seat 为单席 wave/boss 的 base/guide 版本，按 mean 和 scale 标准化，须已有原特征向量。routes 通过 -Variant plain 或 guided 选择。输出均为原始线性分值，未裁剪，不能直接当作概率。attribution 展示干员系数，economy 仅导出系数。共 49 个数据文件，含多版参数和对照组。没有打包训练器、原始样本、游戏模拟引擎或完整自主操作 Agent。
主线使用独立封装的 MAA Copilot 单次执行和地图，作业按需取自 https://prts.maa.plus/ ，只接受相同内部关卡、有部署动作、至少 10 赞且评价充分、好评率至少 90% 的候选。只检查首批 50 条，不保证存在可用解。组内按顺序选首个匹配项。缺失要求须人核对。
依赖随各自官方条款提供。MAA 6.22.0 为独立下载的上游发行包，源代码及许可 https://github.com/MaaAssistantArknights/MaaAssistantArknights/tree/v6.22.0 。MuMu 和游戏均由本人自行安装。
