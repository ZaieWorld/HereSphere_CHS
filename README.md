# HereSphere 简体中文汉化补丁

HereSphere 非官方简体中文本地化补丁，采用 Unreal Engine 外挂 `_P.pak` 方式安装，不包含游戏本体文件。

## 使用技术与语言

- 汉化文本：简体中文（zh-CN）
- Steam 安装路径检测：PowerShell
- Windows 安装与还原入口：批处理（Batch）
- 游戏补丁格式：Unreal Engine `.pak`

GitHub 的 Languages 面板会根据仓库中的 `.ps1` 和 `.bat` 文件自动识别 PowerShell 与 Batchfile。

## 安装

1. 从 [Releases 页面](https://github.com/ZaieWorld/HereSphere_CHS/releases/latest) 下载 `HereSphere_CHS_GitHub.zip` 并解压，确保安装脚本、`find_heresphere_paks.ps1` 与汉化 PAK 放在同一文件夹。
2. 运行 `安装汉化补丁.bat`。
3. 完全退出并重新启动 HereSphere。

脚本会检查 Steam 注册表和 `libraryfolders.vdf` 中的 Steam 库，支持常见正式版和 Demo 版目录。若自动定位失败，可把脚本与 PAK 放入游戏的 `HereSphere\\Content\\Paks` 目录后运行。

## 还原英文

运行 `一键还原英文原版.bat`，脚本会删除安装的外挂汉化 PAK，不会改动原版 PAK。

## 当前范围与限制

补丁包含已有的界面与菜单翻译。部分截图中出现的控件标签和按键动作名称来自打包控件或程序内置文本，当前资源工具无法安全覆盖，可能仍显示英文。这个补丁不修改游戏可执行文件，也不保证覆盖所有界面文字。

## 免责声明

这是社区制作的非官方本地化补丁，与 HereSphere 开发者无关。请先退出游戏再安装或还原。使用前建议备份个人设置。
