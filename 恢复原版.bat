@echo off
chcp 65001 >nul
setlocal
set "GAME_DIR=%~dp0"
if exist "D:\G\CookServeDelicious3Dwgf7\CSD3.exe" set "GAME_DIR=D:\G\CookServeDelicious3Dwgf7"

echo 目标游戏目录: %GAME_DIR%
if not exist "%GAME_DIR%\CSD3.exe" (
    echo 未找到游戏本体 CSD3.exe，请把本补丁文件夹放到游戏根目录后重试。
    pause
    exit /b 1
)

if exist "%GAME_DIR%\data.win.hanhua_backup" (
    copy /Y "%GAME_DIR%\data.win.hanhua_backup" "%GAME_DIR%\data.win" >nul
    echo 已恢复原始 data.win
) else (
    echo 未找到 data.win.hanhua_backup，无法恢复 data.win
)
if exist "%GAME_DIR%\Cabin-Regular.otf.hanhua_backup" (
    copy /Y "%GAME_DIR%\Cabin-Regular.otf.hanhua_backup" "%GAME_DIR%\Cabin-Regular.otf" >nul
)
if exist "%GAME_DIR%\blue_highway_rg.ttf.hanhua_backup" (
    copy /Y "%GAME_DIR%\blue_highway_rg.ttf.hanhua_backup" "%GAME_DIR%\blue_highway_rg.ttf" >nul
)
if exist "%GAME_DIR%\blue_highway_bd.ttf.hanhua_backup" (
    copy /Y "%GAME_DIR%\blue_highway_bd.ttf.hanhua_backup" "%GAME_DIR%\blue_highway_bd.ttf" >nul
)

echo.
echo 已恢复原版文件。
pause
