@echo off
copy /y ".\line-operations-script.exe" "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup" >nul || (
    echo Failed to copy line-operations-script.exe.
    pause
    exit /b 1
)
copy /y ".\key-combinations.txt" "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup" >nul || (
    echo Failed to copy key-combinations.txt.
    pause
    exit /b 1
)
echo Files moved to Startup apps succesfuly.

set /p "runOption=Want to open the line operations script? (y/n) "
if /i "%runOption%"=="y" (
    cd /d "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
    start "" "line-operations-script.exe" >nul || (
        echo Failed to start the app.
        pause
        exit /b 1
    )
    echo Line operations script started succesfuly.
) else (
    echo Line operations script wasn't started.
)
pause