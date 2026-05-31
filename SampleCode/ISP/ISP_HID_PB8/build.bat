@echo off
REM Build and generate binary file for ISP_HID project

echo.
echo ============================================
echo ISP_HID Build Script
echo ============================================
echo.

set BUILD_DIR=%CD%
set FROMELF="c:\Users\Wright\.vcpkg\artifacts\2139c4c6\compilers.arm.armclang\6.24.0\bin\fromelf.exe"

REM Build the project
echo [1/2] Building project...
cd /d "%BUILD_DIR%\KEIL"
cbuild ISP_HID.csolution.yml -r

if %ERRORLEVEL% neq 0 (
    echo Error: Build failed!
    cd /d "%BUILD_DIR%"
    exit /b 1
)

REM Generate binary file
echo.
echo [2/2] Generating binary file...
if exist "out\ISP_HID\ISP_HID\ISP_HID.axf" (
    %FROMELF% --bin "out\ISP_HID\ISP_HID\ISP_HID.axf" --output="out\ISP_HID\ISP_HID\ISP_HID.bin"
    if %ERRORLEVEL% equ 0 (
        echo.
        echo ============================================
        echo Build SUCCESSFUL!
        echo Output files:
        echo   - out\ISP_HID\ISP_HID\ISP_HID.axf
        echo   - out\ISP_HID\ISP_HID\ISP_HID.bin
        echo ============================================
        echo.
    ) else (
        echo Error: Failed to generate binary file!
        cd /d "%BUILD_DIR%"
        exit /b 1
    )
) else (
    echo Error: AXF file not found!
    cd /d "%BUILD_DIR%"
    exit /b 1
)

cd /d "%BUILD_DIR%"
exit /b 0
