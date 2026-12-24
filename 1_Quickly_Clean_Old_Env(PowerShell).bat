REM 清理 build、dist 文件夹和 .spec 文件
powershell -Command "Remove-Item -LiteralPath 'build','dist' -Recurse -Force -ErrorAction SilentlyContinue"
powershell -Command "Remove-Item -LiteralPath '*.spec' -Force -ErrorAction SilentlyContinue"
powershell -Command "Remove-Item -LiteralPath 'build_log.txt' -Force -ErrorAction SilentlyContinue"
