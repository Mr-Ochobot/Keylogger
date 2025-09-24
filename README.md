USB Keylogger & Screenshot Capture Tool
<p align="center"> <img src="https://img.shields.io/badge/Python-3.8%2B-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python"> <img src="https://img.shields.io/badge/Platform-Windows-0078D6?style=for-the-badge&logo=windows&logoColor=white" alt="Windows"> <img src="https://img.shields.io/badge/License-GPL--3.0-3DA639?style=for-the-badge&logo=gnu&logoColor=white" alt="GPL-3.0"> </p>
Overview

Advanced monitoring tool that combines keystroke logging and automated screenshot capture capabilities in a single standalone executable. Designed for security research and educational purposes.

Keylogging Capabilities

     Real-time keystroke capture with precise timing

     Special keys processing (Enter, Space, Tab, Backspace, etc.)

     Stealth mode operation with suppressed key events

     Timestamped logs for accurate activity tracking

 Screenshot Automation

     Periodic capture every 30 seconds (configurable)

     Image compression with optimized PNG quality

     Automatic naming with datetime stamps

     Dedicated folder organization

 Deployment Features

     Standalone executable - no Python required on target

     USB auto-detection - finds removable drives automatically

     Autorun support - optional automatic execution

     Hidden operation - runs in background silently
    
 Configuration Options
Modify Capture Intervals

Edit the timing values in the source code before building:
python

# Screenshot interval (seconds)
SCREENSHOT_INTERVAL = 30

# Keylogging refresh rate
KEYCHECK_DELAY = 0.1

Customize Output Format
python

# Log entry format customization
log_entry = f"[{timestamp}] KEY: {key} | APP: {active_window}"

# Image quality settings
screenshot.save(quality=85, optimize=True)

 Technical Details
Dependencies Required for Build
python

keyboard      # Low-level keyboard input capture
pyautogui     # Screenshot functionality
Pillow        # Image processing and compression
pywin32       # Windows API integration
pyinstaller   # Executable compilation

System Requirements

    OS: Windows 7/10/11 (Linux/macOS with modifications)

    Architecture: x86/x64

    Permissions: Administrator rights recommended

    Storage: Minimum 100MB free space on USB drive
    

 Troubleshooting
Common Issues & Solutions
Issue	Solution
Executable not running	Disable antivirus temporarily or add exclusion
No screenshots captured	Run as Administrator for screen capture permissions
Keylogger not working	Ensure keyboard module compiled correctly
USB not detected	Check drive letter assignments and permissions
Debug Mode Activation

Enable verbose logging by modifying the exception handling:
python

# Change from silent fail to logging
except Exception as e:
    # Remove 'pass' and add:
    with open("debug.log", "a") as f:
        f.write(f"ERROR: {str(e)}\n"))

 Contributing

Developer: [Mr-Ochobot]
Version: 1.0.0


<div align="center">

⚠️ RESPONSIBLE USAGE REQUIRED ⚠️

Always obtain proper authorization before monitoring any system
</div>
