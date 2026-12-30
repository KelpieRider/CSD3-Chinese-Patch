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

if not exist "%GAME_DIR%\data.win.hanhua_backup" (
    copy /Y "%GAME_DIR%\data.win" "%GAME_DIR%\data.win.hanhua_backup" >nul
    echo 已备份原始 data.win
)
if not exist "%GAME_DIR%\Cabin-Regular.otf.hanhua_backup" (
    copy /Y "%GAME_DIR%\Cabin-Regular.otf" "%GAME_DIR%\Cabin-Regular.otf.hanhua_backup" >nul
)
if not exist "%GAME_DIR%\blue_highway_rg.ttf.hanhua_backup" (
    copy /Y "%GAME_DIR%\blue_highway_rg.ttf" "%GAME_DIR%\blue_highway_rg.ttf.hanhua_backup" >nul
)
if not exist "%GAME_DIR%\blue_highway_bd.ttf.hanhua_backup" (
    copy /Y "%GAME_DIR%\blue_highway_bd.ttf" "%GAME_DIR%\blue_highway_bd.ttf.hanhua_backup" >nul
)

copy /Y "%~dp0data.win" "%GAME_DIR%\data.win" >nul
copy /Y "%~dp0Cabin-Regular.otf" "%GAME_DIR%\Cabin-Regular.otf" >nul
copy /Y "%~dp0blue_highway_rg.ttf" "%GAME_DIR%\blue_highway_rg.ttf" >nul
copy /Y "%~dp0blue_highway_bd.ttf" "%GAME_DIR%\blue_highway_bd.ttf" >nul

echo.
echo 汉化补丁安装完成！启动游戏即可。
echo 如需恢复原版，请运行 恢复原版.bat
pause
