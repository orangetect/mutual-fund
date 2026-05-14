@echo off
:: 获取当前文件夹路径
set "ROOT_PATH=%~dp0"

echo 正在检查 Python 依赖...
pip install fastapi uvicorn pydantic

echo.
echo 正在启动 Valuation Grid 策略引擎...
:: 启动后端服务
start "" python app.py

:: 等待 3 秒确保服务就绪
timeout /t 3 /nobreak >nul

:: 自动打开浏览器加载 demo.html
echo 正在启动前端界面...
start "" "%ROOT_PATH%demo.html"

echo.
echo 启动完毕！后端已在后台运行，前端页面已打开。
pause