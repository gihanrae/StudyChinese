@echo off
setlocal

echo ==============================
echo   Git Add / Commit / Push
echo ==============================
echo.

rem Always run from the folder this file lives in
pushd "%~dp0"

git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
    echo This folder is not a git repository.
    popd
    pause
    exit /b 1
)

git add -A

echo Changes to be committed:
git status --short
echo.

rem Message can be passed as arguments, or typed when asked
set "COMMIT_MSG=%*"
if not defined COMMIT_MSG set /p COMMIT_MSG="Enter commit message: "

if not defined COMMIT_MSG (
    echo No commit message entered. Aborting.
    popd
    pause
    exit /b 1
)

rem Double quotes inside the message would break the command
set "COMMIT_MSG=%COMMIT_MSG:"='%"

git commit -m "%COMMIT_MSG%"
if errorlevel 1 (
    echo.
    echo Commit failed or nothing to commit. Skipping push.
    popd
    pause
    exit /b 1
)

git push
if errorlevel 1 (
    echo.
    echo Push failed. Check the error above.
    popd
    pause
    exit /b 1
)

echo.
echo Done.
popd
pause
