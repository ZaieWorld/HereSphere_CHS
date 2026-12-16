@echo off
chcp 65001 >nul
setlocal EnableExtensions
set "PAK_NAME=HereSphere-WindowsNoEditor_CHS_P.pak"
set "SRC_PAK=%~dp0%PAK_NAME%"
set "PAKS_DIR="
set "PATH_FILE=%TEMP%\heresphere_paks_%RANDOM%.txt"
echo ==================================================
echo   HereSphere 简体中文汉化补丁 - 一键安装程序
echo ==================================================
echo.
if not exist "%SRC_PAK%" goto MissingPatch
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0find_heresphere_paks.ps1" -ScriptDirectory "%~dp0" > "%PATH_FILE%"
if errorlevel 1 goto NotFound
set /p PAKS_DIR=<"%PATH_FILE%"
del "%PATH_FILE%" >nul 2>nul
if not defined PAKS_DIR goto NotFound
echo 已定位："%PAKS_DIR%"
if /i "%~1"=="--dry-run" goto DryRun
copy /y "%SRC_PAK%" "%PAKS_DIR%\%PAK_NAME%" >nul
if errorlevel 1 goto CopyFailed
echo [成功] 汉化补丁安装完成！
goto Done
:MissingPatch
echo [错误] 未找到补丁文件："%SRC_PAK%"
goto Failed
:NotFound
if exist "%PATH_FILE%" del "%PATH_FILE%" >nul 2>nul
echo [错误] 未能找到 HereSphere 的 Paks 目录。
echo 请将脚本和补丁包放入游戏的 HereSphere\Content\Paks 目录，或把 HereSphere 文件夹放在脚本旁。
goto Failed
:CopyFailed
echo [失败] 复制失败，请关闭游戏并检查目录权限。
goto Failed
:DryRun
echo [检查模式] 定位成功；未复制文件。
goto Done
:Failed
echo.
pause
exit /b 1
:Done
echo.
pause
exit /b 0