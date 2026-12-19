@echo off
setlocal
rem Place beside ModUploader.exe and the BBT_STR workspace.
pushd "%~dp0" || exit /b 1
".\ModUploader.exe" upload -w "BBT_STR" --skip-preview
set "result=%errorlevel%"
popd
if not "%result%"=="0" pause
exit /b %result%
