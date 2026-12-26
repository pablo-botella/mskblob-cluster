@echo off
rem Builds mskblob-cluster.exe in this folder, without debug information or local
rem paths. It is built with cgo: it takes gcc or clang in the PATH.
setlocal
cd /d "%~dp0"
go build -trimpath -ldflags "-s -w" -o mskblob-cluster.exe .
if errorlevel 1 (
    echo build of mskblob-cluster failed: it takes a C compiler, gcc or clang, in the PATH
    exit /b 1
)
"%~dp0mskblob-cluster.exe" version
