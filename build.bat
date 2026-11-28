@echo off
rem Tests, then builds release\HD2 Mod Setting GUI.exe (WPF on .NET Framework 4.8:
rem the one file a player needs). Needs the .NET SDK (8 or later): dotnet on PATH,
rem or set DOTNET to its dotnet.exe.
cd /d "%~dp0"
if "%DOTNET%"=="" set DOTNET=dotnet
"%DOTNET%" test Hd2ModSettingGui.sln -c Release || exit /b 1
"%DOTNET%" build src\Hd2ModSettingGui\Hd2ModSettingGui.csproj -c Release || exit /b 1
if not exist release mkdir release
copy /y "src\Hd2ModSettingGui\bin\Release\net48\HD2 Mod Setting GUI.exe" "release\HD2 Mod Setting GUI.exe" >nul || exit /b 1
rem the same window as a plugin of HD2 Mod Quick Deploy, added on its Plugins page
"%DOTNET%" build src\Hd2ModSettingGui.Plugin\Hd2ModSettingGui.Plugin.csproj -c Release || exit /b 1
copy /y "src\Hd2ModSettingGui.Plugin\bin\Release\net48\HD2QD.Settings.dll" "release\HD2QD.Settings.dll" >nul || exit /b 1
rem the maintainer's signature: Quick Deploy then shows this build as an official plugin, whatever
rem its version. Where the signing tool or its key is not (someone else's build), it says so and
rem leaves the file unsigned
if exist "%~dp0..\hd2-mod-cli\tools\sign_plugin.py" python "%~dp0..\hd2-mod-cli\tools\sign_plugin.py" "release\HD2QD.Settings.dll" || exit /b 1
echo.
echo Built: release\HD2 Mod Setting GUI.exe and the Quick Deploy plugin release\HD2QD.Settings.dll
