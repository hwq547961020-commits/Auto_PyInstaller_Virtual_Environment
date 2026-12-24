@echo off
REM ====================================================
REM  PyInstaller Tkinter GUI 一键打包脚本
REM ====================================================

chcp 65001 >nul
setlocal

REM === 配置部分 ===
set APP_NAME=S-parameter_Viewer
set ENTRY_FILE=S-parameter_Viewer.py
set ICON_FILE=ipt.ico
set REQUIREMENTS=requirements.txt
set PYINSTALLER_OPTS=--onefile --noconsole --clean

REM === 清理旧环境和文件 ===
echo [Step 1/5] 清理旧环境...
if exist venv rmdir /s /q venv
if exist build rmdir /s /q build
if exist dist rmdir /s /q dist
if exist %APP_NAME%.spec del %APP_NAME%.spec

REM === 创建虚拟环境 ===
echo [Step 2/5] 创建虚拟环境...
python -m venv venv
call venv\Scripts\activate

REM === 安装依赖 ===
echo [Step 3/5] 安装依赖...
if exist %REQUIREMENTS% (
    pip install -r %REQUIREMENTS% -i https://mirrors.aliyun.com/pypi/simple/ 
)
pip install pyinstaller -i https://mirrors.aliyun.com/pypi/simple/ 

REM === 获取 Tcl/Tk 路径 ===
for /f "delims=" %%i in ('python -c "import os,sys; print(os.path.join(sys.base_prefix, 'tcl'))"') do set TCL_DIR=%%i

REM === 打包程序 ===
echo [Step 4/5] 开始打包 %ENTRY_FILE% ...
pyinstaller %ENTRY_FILE% %PYINSTALLER_OPTS% ^
--add-data "%TCL_DIR%\tcl8.6;tcl8.6" ^
--add-data "%TCL_DIR%\tk8.6;tk8.6" ^
--name %APP_NAME% ^
--icon %ICON_FILE% > build_log.txt 2>&1

REM === 清理虚拟环境 ===
echo [Step 5/5] 清理虚拟环境...
rmdir /s /q venv
rmdir /s /q build
del /q *.spec

echo.
echo ============================================
echo ✅ 打包完成！
echo 🔹 输出 EXE: dist\%APP_NAME%.exe
echo 🔹 打包日志: build_log.txt
echo ============================================
pause
endlocal

