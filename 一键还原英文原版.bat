@echo off
chcp 65001 >nul
setlocal EnableExtensions
set "PAK_NAME=HereSphere-WindowsNoEditor_CHS_P.pak"
set "PAKS_DIR="
set "PATH_FILE=%TEMP%\heresphere_paks_%RANDOM%.txt"
echo ==================================================
echo   HereSphere 简体中文汉化补丁 - 一键还原英文原版
echo ==================================================
echo.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0find_heresphere_paks.ps1" -ScriptDirectory "%~dp0" > "%PATH_FILE%"
if errorlevel 1 goto NotFound
set /p PAKS_DIR=<"%PATH_FILE%"
del "%PATH_FILE%" >nul 2>nul
if not defined PAKS_DIR goto NotFound
echo 已定位："%PAKS_DIR%"
if /i "%~1"=="--dry-run" goto DryRun
if not exist "%PAKS_DIR%\%PAK_NAME%" goto AlreadyClean
del /f /q "%PAKS_DIR%\%PAK_NAME%"
if exist "%PAKS_DIR%\%PAK_NAME%" goto RemoveFailed
if exist "%PAKS_DIR%\%PAK_NAME%.bak" del /f /q "%PAKS_DIR%\%PAK_NAME%.bak"
echo [成功] 已移除汉化补丁，游戏已恢复英文原版。
goto Done
:AlreadyClean
echo [提示] 未检测到汉化补丁，当前已是英文原版。
goto Done
:NotFound
if exist "%PATH_FILE%" del "%PATH_FILE%" >nul 2>nul
echo [错误] 未能找到 HereSphere 的 Paks 目录。
echo 请将脚本放入游戏的 HereSphere\Content\Paks 目录，或把 HereSphere 文件夹放在脚本旁。
goto Failed
:RemoveFailed
echo [失败] 无法删除补丁文件，请关闭游戏并检查目录权限。
goto Failed
:DryRun
echo [检查模式] 定位成功；未删除文件。
goto Done
:Failed
echo.
pause
exit /b 1
:Done
echo.
pause
exit /b 0