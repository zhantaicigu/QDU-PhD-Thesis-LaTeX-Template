@echo off
setlocal
cd /d "%~dp0"
if defined QDU_TEXBIN goto :check_texbin
for %%I in (xelatex.exe) do set "QDU_XELATEX=%%~$PATH:I"
if defined QDU_XELATEX for %%I in ("%QDU_XELATEX%") do set "QDU_TEXBIN=%%~dpI"
if not defined QDU_TEXBIN set "QDU_TEXBIN=D:\texlive\2020\bin\win32"
:check_texbin
if not exist "%QDU_TEXBIN%\xelatex.exe" (
  echo XeLaTeX not found. Set QDU_TEXBIN to the TeX Live 2020 bin directory.
  if not "%~1"=="--no-pause" pause
  exit /b 2
)
rem This PATH change is local to this process and its children only.
set "PATH=%QDU_TEXBIN%;%PATH%"
if not exist "build-main" mkdir "build-main"
for /L %%i in (1,1,3) do (
  echo XeLaTeX main pass %%i of 3 ...
  "%QDU_TEXBIN%\xelatex.exe" -synctex=1 -recorder -interaction=nonstopmode -halt-on-error -file-line-error -output-directory="build-main" main.tex > "build-main\pass-%%i.txt" 2>&1
  if errorlevel 1 goto :failed
)
copy /y "build-main\main.pdf" "main.pdf" >nul
if errorlevel 1 goto :copyfailed
copy /y "build-main\main.synctex.gz" "main.synctex.gz" >nul
echo Build succeeded: main.pdf
if not "%~1"=="--no-pause" pause
exit /b 0
:failed
echo Build failed. See build-main\main.log and build-main\pass-*.txt.
echo The previous root main.pdf has not been replaced.
if not "%~1"=="--no-pause" pause
exit /b 1
:copyfailed
copy /y "build-main\main.pdf" "main-fixed.pdf" >nul
echo An unlocked copy is also available as main-fixed.pdf.
echo Compilation succeeded but main.pdf could not be replaced. Close the PDF viewer and retry.
echo The new PDF is available as build-main\main.pdf.
if not "%~1"=="--no-pause" pause
exit /b 3
