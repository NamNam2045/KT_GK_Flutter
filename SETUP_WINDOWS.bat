@echo off
setlocal EnableDelayedExpansion

set "SOURCE_DIR=%~dp0"
set "OUTPUT_DIR=%SOURCE_DIR%news_app_midterm_ready"

echo ==============================================
echo   NEWS APP FLUTTER - TU DONG TAO PROJECT RUN

echo ==============================================

after_path_check:
where flutter >nul 2>nul
if errorlevel 1 (
  echo [LOI] Khong tim thay lenh flutter.
  echo Hay cai Flutter SDK va them flutter vao PATH truoc.
  pause
  exit /b 1
)

if exist "%OUTPUT_DIR%" (
  echo Dang xoa thu muc cu: %OUTPUT_DIR%
  rmdir /s /q "%OUTPUT_DIR%"
)

echo.
echo [1/4] Tao project Flutter goc...
flutter create "%OUTPUT_DIR%"
if errorlevel 1 (
  echo [LOI] flutter create that bai.
  pause
  exit /b 1
)

echo.
echo [2/4] Copy source code vao project...
xcopy "%SOURCE_DIR%lib" "%OUTPUT_DIR%\lib\" /E /I /Y >nul
xcopy "%SOURCE_DIR%test" "%OUTPUT_DIR%\test\" /E /I /Y >nul
copy /Y "%SOURCE_DIR%pubspec.yaml" "%OUTPUT_DIR%\pubspec.yaml" >nul
copy /Y "%SOURCE_DIR%.gitignore" "%OUTPUT_DIR%\.gitignore" >nul
copy /Y "%SOURCE_DIR%README.md" "%OUTPUT_DIR%\README.md" >nul

echo.
echo [3/4] Cai package...
pushd "%OUTPUT_DIR%"
flutter pub get
if errorlevel 1 (
  echo [LOI] flutter pub get that bai.
  popd
  pause
  exit /b 1
)

echo.
echo [4/4] Hoan tat.
echo Ban co the mo thu muc sau bang VS Code:
echo %OUTPUT_DIR%
echo.
echo Lenh chay:
echo   flutter run
popd
pause
