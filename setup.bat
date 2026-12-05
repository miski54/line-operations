@echo off

if exist "%APPDATA%\line-operations-script" (
    if exist "%APPDATA%\line-operations-script\key-combinations.txt" (
        set /p "AppDataOption=line-operations-script folder with key-combinations.txt already exists in %APPDATA%. Do you want to replace the .txt file with the new one? (y/n) "
        if /i "%AppDataOption%"=="y" (
            del "%APPDATA%\line-operations-script\key-combinations.txt" >nul || (
                echo Failed to delete the old key-combinations.txt file. If you're using the script right now, close it and open the .bat file again.
                pause
                exit /b 1
            )
            echo Old key-combinations.txt removed successfully

            copy /y ".\key-combinations.txt" "%APPDATA%\line-operations-script" >nul || (
                echo Failed to copy key-combinations.txt
                pause
                exit /b 1
            )
            echo New key-combinations.txt successfully copied to %APPDATA%\line-operations-script
        )
    )
    copy /y ".\key-combinations.txt" "%APPDATA%\line-operations-script" >nul || (
        echo Failed to copy key-combinations.txt
        pause
        exit /b 1
    )
    echo key-combinations.txt successfully copied to %APPDATA%\line-operations-script
)

if not exist "%APPDATA%\line-operations-script\" (
    mkdir "%APPDATA%\line-operations-script" >nul || (
        echo Failed to make script folder in App Data
        pause
        exit /b 1
    )
    echo Made line-operations-script folder in %APPDATA%
    
    copy /y ".\key-combinations.txt" "%APPDATA%\line-operations-script" >nul || (
        echo Failed to copy key-combinations.txt
        pause
        exit /b 1
    )
    echo key-combinations.txt successfully copied to %APPDATA%\line-operations-script
)



if exist "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\line-operations-script.exe" (
    set /p "ExeOption=line-operations-script folder already exists in %APPDATA%. Do you want to replace it with the new folder? (y/n) "
    if /i "%ExeOption%"=="y" (
        del "%APPDATA%\line-operations-script" >nul || (
            echo Failed to delete the old exe file. If youre using the script right now, close it and open the .bat file again.
            pause
            exit /b 1
        )
        echo Old exe file removed successfully
    )
)



copy /y ".\line-operations-script.exe" "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup" >nul || (
    echo Failed to copy line-operations-script.exe
    pause
    exit /b 1
)
echo line-operations-script.exe successfully copied to Startup folder



set /p "runOption=Do you want to open line operations script? (y/n) "
if /i "%runOption%"=="y" (
    start "" /d "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup" "line-operations-script.exe" >nul || (
        echo Failed to start the app
        pause
        exit /b 1
    )
    echo Line operations script started successfully
) else (
    echo Line operations script wasn't started
)
pause