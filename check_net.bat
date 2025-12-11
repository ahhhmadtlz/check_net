:: Script Author: AhmadTlz
@echo off
setlocal enabledelayedexpansion
title Internet Connection Monitor - Enhanced
:MENU
cls
color 0B
echo.
echo     ================================================================
echo              INTERNET CONNECTION MONITOR - ENHANCED v2.0
echo     ================================================================
echo.
echo     Select monitoring mode:
echo.
echo     [1] Quick Check - Continuous (1 ping, keeps monitoring)
echo     [2] Standard Check - Continuous (4 pings, keeps monitoring)
echo     [3] Quick Check - Single (1 ping, runs once)
echo     [4] Minimal Monitor - Ultra Fast (1 ping, 3 sec interval)
echo.
echo     [5] Exit
echo.
set /p choice="     Enter your choice (1-5): "

if "%choice%"=="1" (
    set PING_COUNT=1
    set CONTINUOUS=1
    set MINIMAL=
    goto START_MONITOR
)
if "%choice%"=="2" (
    set PING_COUNT=4
    set CONTINUOUS=1
    set MINIMAL=
    goto START_MONITOR
)
if "%choice%"=="3" (
    set PING_COUNT=1
    set CONTINUOUS=
    set MINIMAL=
    goto START_MONITOR
)
if "%choice%"=="4" (
    set PING_COUNT=1
    set CONTINUOUS=1
    set MINIMAL=1
    goto START_MONITOR
)
if "%choice%"=="5" exit /b
echo.
echo     Invalid choice! Please enter 1-5.
echo.
pause
goto MENU

:START_MONITOR
set CHECK_NUM=0
set CONTINUOUS_CHECKS=0
set OFFLINE_CHECKS=0
set ONLINE_CHECKS=0

:CHECK_CONNECTION
set /a CHECK_NUM+=1
set /a CONTINUOUS_CHECKS+=1
set ONLINE_COUNT=0
set TOTAL_LOSS=0

REM Check if minimal mode
if defined MINIMAL (
    REM Minimal mode - single line output
    echo.
    echo [%time%] Checking...

    REM Google Check
    set "GOOGLE_REPLY=No response received"
    for /f "tokens=*" %%a in ('ping -n 1 -w 1000 8.8.8.8 2^>^&1') do (
        set "LINE=%%a"
        echo !LINE! | findstr /i "Reply from" >nul 2>&1
        if !errorlevel!==0 (
            set "GOOGLE_REPLY=%%a"
        ) else (
            echo !LINE! | findstr /i "timed out unreachable failed failure" >nul 2>&1
            if !errorlevel!==0 set "GOOGLE_REPLY=%%a"
        )
    )
    echo   Google: !GOOGLE_REPLY!

    REM Amazon Check
    set "AMAZON_REPLY=No response received"
    for /f "tokens=*" %%a in ('ping -n 1 -w 1000 54.239.28.85 2^>^&1') do (
        set "LINE=%%a"
        echo !LINE! | findstr /i "Reply from" >nul 2>&1
        if !errorlevel!==0 (
            set "AMAZON_REPLY=%%a"
        ) else (
            echo !LINE! | findstr /i "timed out unreachable failed failure" >nul 2>&1
            if !errorlevel!==0 set "AMAZON_REPLY=%%a"
        )
    )
    echo   Amazon: !AMAZON_REPLY!

    REM Cloudflare Check
    set "CLOUDFLARE_REPLY=No response received"
    for /f "tokens=*" %%a in ('ping -n 1 -w 1000 1.1.1.1 2^>^&1') do (
        set "LINE=%%a"
        echo !LINE! | findstr /i "Reply from" >nul 2>&1
        if !errorlevel!==0 (
            set "CLOUDFLARE_REPLY=%%a"
        ) else (
            echo !LINE! | findstr /i "timed out unreachable failed failure" >nul 2>&1
            if !errorlevel!==0 set "CLOUDFLARE_REPLY=%%a"
        )
    )
    echo   Cloudflare: !CLOUDFLARE_REPLY!
    echo   -------------------------------------------------------------------------------

    REM Wait 3 seconds with Q to quit option
    for /l %%i in (3,-1,1) do (
        choice /c QN /t 1 /d N >nul 2>&1
        if !errorlevel!==1 goto MENU
    )
    goto CHECK_CONNECTION
)

REM Normal mode continues below
color 0E
echo.
echo ================================================================================
echo                      INTERNET CONNECTION MONITOR
echo ================================================================================
echo.
echo  Timestamp: %date% %time%
if defined CONTINUOUS (
    echo  Mode: CONTINUOUS MONITORING - Check #!CONTINUOUS_CHECKS! - Pings: %PING_COUNT%
    echo  Online Checks: !ONLINE_CHECKS! - Offline Checks: !OFFLINE_CHECKS!
) else (
    echo  Mode: SINGLE CHECK - Pings per service: %PING_COUNT%
)
echo.
echo ================================================================================
echo.

REM ===== GOOGLE CLOUD CHECK =====
echo  [1/3] GOOGLE CLOUD DNS (8.8.8.8)
echo  -------------------------------------------------------------------------------
set GOOGLE_OK=0
for /f "tokens=*" %%a in ('ping -n %PING_COUNT% -w 1000 8.8.8.8 2^>^&1 ^| findstr /i "reply TTL= lost Average"') do (
    echo       %%a
    set GOOGLE_OK=1
)
if !GOOGLE_OK!==1 (
    set /a ONLINE_COUNT+=1
    echo       Status: [OK] ONLINE
) else (
    echo       Status: [FAIL] OFFLINE - No response
    set /a TOTAL_LOSS+=1
)
echo.

REM ===== AMAZON AWS CHECK =====
echo  [2/3] AMAZON AWS (54.239.28.85)
echo  -------------------------------------------------------------------------------
set AMAZON_OK=0
for /f "tokens=*" %%a in ('ping -n %PING_COUNT% -w 1000 54.239.28.85 2^>^&1 ^| findstr /i "reply TTL= lost Average"') do (
    echo       %%a
    set AMAZON_OK=1
)
if !AMAZON_OK!==1 (
    set /a ONLINE_COUNT+=1
    echo       Status: [OK] ONLINE
) else (
    echo       Status: [FAIL] OFFLINE - No response
    set /a TOTAL_LOSS+=1
)
echo.

REM ===== CLOUDFLARE CHECK =====
echo  [3/3] CLOUDFLARE DNS (1.1.1.1)
echo  -------------------------------------------------------------------------------
set CLOUDFLARE_OK=0
for /f "tokens=*" %%a in ('ping -n %PING_COUNT% -w 1000 1.1.1.1 2^>^&1 ^| findstr /i "reply TTL= lost Average"') do (
    echo       %%a
    set CLOUDFLARE_OK=1
)
if !CLOUDFLARE_OK!==1 (
    set /a ONLINE_COUNT+=1
    echo       Status: [OK] ONLINE
) else (
    echo       Status: [FAIL] OFFLINE - No response
    set /a TOTAL_LOSS+=1
)
echo.

REM ===== FINAL RESULTS =====
echo ================================================================================
echo                              SUMMARY RESULTS
echo ================================================================================
echo.

if !ONLINE_COUNT!==3 (
    color 0A
    set /a ONLINE_CHECKS+=1
    echo     ================================================================
    echo       *** ALL SERVICES ONLINE - CONNECTION HEALTHY ***
    echo     ================================================================
    echo.
    echo     Services Online: !ONLINE_COUNT!/3
    echo     Connection Quality: EXCELLENT
    echo.
    if defined CONTINUOUS (
        echo     Total checks: !CONTINUOUS_CHECKS! - Online: !ONLINE_CHECKS! - Offline: !OFFLINE_CHECKS!
        echo.
        echo ================================================================================
        echo.
        echo  Connection is healthy! Continuing to monitor...
        echo  Type 'reload' or 'reset' + Enter to clear screen, Q + Enter to quit, or wait 10 seconds...
        echo.

        REM Wait with ability to quit or reload
        for /l %%i in (10,-1,1) do (
            choice /c QNR /t 1 /d N >nul 2>&1
            if !errorlevel!==1 goto MENU
            if !errorlevel!==3 cls & goto CHECK_CONNECTION
        )
        goto CHECK_CONNECTION
    ) else (
        echo ================================================================================
        echo.
        echo  Press any key to return to menu...
        pause >nul
        goto MENU
    )
) else if !ONLINE_COUNT!==2 (
    color 0E
    set /a OFFLINE_CHECKS+=1
    echo     ================================================================
    echo       *** PARTIAL CONNECTION - SOME ISSUES DETECTED ***
    echo     ================================================================
    echo.
    echo     Services Online: !ONLINE_COUNT!/3
    echo     Services Offline: !TOTAL_LOSS!/3
    echo     Connection Quality: DEGRADED
) else if !ONLINE_COUNT!==1 (
    color 0C
    set /a OFFLINE_CHECKS+=1
    echo     ================================================================
    echo       *** SEVERE CONNECTION ISSUES - LIMITED ACCESS ***
    echo     ================================================================
    echo.
    echo     Services Online: !ONLINE_COUNT!/3
    echo     Services Offline: !TOTAL_LOSS!/3
    echo     Connection Quality: POOR
) else (
    color 0C
    set /a OFFLINE_CHECKS+=1
    echo     ================================================================
    echo       *** NO CONNECTION - ALL SERVICES OFFLINE ***
    echo     ================================================================
    echo.
    echo     Services Online: !ONLINE_COUNT!/3
    echo     Services Offline: !TOTAL_LOSS!/3
    echo     Connection Quality: FAILED
)

echo.
echo ================================================================================

if defined CONTINUOUS (
    echo.
    echo  Total checks: !CONTINUOUS_CHECKS! - Online: !ONLINE_CHECKS! - Offline: !OFFLINE_CHECKS!
    echo  Type 'reload' or 'reset' + Enter to clear screen, Q + Enter to quit, or wait 5 seconds...
    echo.

    REM Wait with ability to quit or reload
    for /l %%i in (5,-1,1) do (
        choice /c QNR /t 1 /d N >nul 2>&1
        if !errorlevel!==1 goto MENU
        if !errorlevel!==3 cls & goto CHECK_CONNECTION
    )
    goto CHECK_CONNECTION
) else (
    echo.
    echo  Press any key to return to menu...
    pause >nul
    goto MENU
)
