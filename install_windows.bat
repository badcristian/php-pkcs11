@echo off
REM Installation script for PHP PKCS11 extension on Windows

echo Installing PHP PKCS11 Extension...
echo.

REM Check if PHP is in PATH
where php >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: PHP not found in PATH
    echo Please add PHP to your system PATH or specify the PHP directory
    exit /b 1
)

REM Get PHP extension directory
for /f "tokens=2 delims=>" %%i in ('php -r "echo ini_get('extension_dir');"') do set PHP_EXT_DIR=%%i

echo PHP Extension Directory: %PHP_EXT_DIR%
echo.

REM Check if the compiled DLL exists (Release_TS build)
if exist "C:\php-sdk\phpdev\vs17\x64\php-src\x64\Release_TS\php_pkcs11.dll" (
    echo Found compiled DLL in Release_TS directory
    copy /Y "C:\php-sdk\phpdev\vs17\x64\php-src\x64\Release_TS\php_pkcs11.dll" "%PHP_EXT_DIR%\"
    if %ERRORLEVEL% EQ 0 (
        echo Successfully copied php_pkcs11.dll to %PHP_EXT_DIR%
    ) else (
        echo ERROR: Failed to copy DLL. You may need to run this script as Administrator
        exit /b 1
    )
) else if exist "x64\Release_TS\php_pkcs11.dll" (
    echo Found compiled DLL in local Release_TS directory
    copy /Y "x64\Release_TS\php_pkcs11.dll" "%PHP_EXT_DIR%\"
    if %ERRORLEVEL% EQ 0 (
        echo Successfully copied php_pkcs11.dll to %PHP_EXT_DIR%
    ) else (
        echo ERROR: Failed to copy DLL. You may need to run this script as Administrator
        exit /b 1
    )
) else (
    echo ERROR: Could not find php_pkcs11.dll
    echo Please ensure you have built the extension first using:
    echo   nmake
    exit /b 1
)

echo.
echo Installation complete!
echo.
echo To enable the extension, add the following line to your php.ini:
echo   extension=pkcs11
echo.
echo You can find your php.ini location by running:
echo   php --ini
echo.

REM Test if the extension loads
php -m | findstr /i pkcs11 >nul
if %ERRORLEVEL% EQ 0 (
    echo The PKCS11 extension is already enabled and loaded successfully!
) else (
    echo After adding the extension to php.ini, verify it loads with:
    echo   php -m ^| findstr pkcs11
)