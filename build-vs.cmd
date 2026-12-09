@echo off
setlocal
cd /d "%~dp0"
if not defined QT_ROOT set "QT_ROOT=C:\Qt\6.12.1\mingw_64"
if not defined MINGW_ROOT set "MINGW_ROOT=C:\Qt\Tools\mingw1510_64"
if not exist "%MINGW_ROOT%\bin\g++.exe" if exist "C:\Qt\Tools\mingw1520_64\bin\g++.exe" set "MINGW_ROOT=C:\Qt\Tools\mingw1520_64"
set "PATH=%QT_ROOT%\bin;%MINGW_ROOT%\bin;C:\Qt\Tools\CMake_64\bin;C:\Qt\Tools\Ninja;%PATH%"
set "BUILD=build-vs\%~1"
if /i "%~2"=="clean" (
    if exist "%BUILD%\CMakeCache.txt" cmake --build "%BUILD%" --target clean
    exit /b
)
if not exist "%QT_ROOT%\lib\cmake\Qt6\Qt6Config.cmake" (
    echo ERROR: Qt kit not found: %QT_ROOT%
    exit /b 1
)
if not exist "%MINGW_ROOT%\bin\g++.exe" (
    echo ERROR: MinGW not found: %MINGW_ROOT%
    exit /b 1
)
where cmake >nul 2>&1 || (
    echo ERROR: CMake not found
    exit /b 1
)
where ninja >nul 2>&1 || (
    echo ERROR: Ninja not found
    exit /b 1
)
echo Configuring with %MINGW_ROOT%
cmake -S . -B "%BUILD%" -G Ninja "-DCMAKE_BUILD_TYPE=%~1" "-DCMAKE_PREFIX_PATH=%QT_ROOT%" "-DCMAKE_CXX_COMPILER=%MINGW_ROOT%\bin\g++.exe" || exit /b 1
if /i "%~2"=="rebuild" (
    cmake --build "%BUILD%" --clean-first || exit /b 1
) else (
    cmake --build "%BUILD%" || exit /b 1
)
"%QT_ROOT%\bin\windeployqt.exe" --qmldir "%CD%" "%BUILD%\GameLauncher.exe" || exit /b 1
exit /b 0