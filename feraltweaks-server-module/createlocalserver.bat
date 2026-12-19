@echo off
if not defined git set git="https://github.com/Cpeers1/Centuria.git --branch major-1.7-develop"
set dir=%cd%

echo
echo ---------------------------------------------------------------------------------------------------------------
echo
echo WARNING!
echo This script bypasses the use of polytool, the build tool used by centuria since 1.7.4
echo
echo Polytool manages dependencies automatically and this script is unable to locate all of them
echo as such may cease to function in future builds, please use git bash to run the .sh version instead if possible!
echo
echo ---------------------------------------------------------------------------------------------------------------
echo
echo Updating standalone installation for testing...

echo Cloning git repository...
set tmpdir="%userprofile%\AppData\Local\Temp\build-centuria-standalone-module"
if EXIST "%tmpdir%" rmdir /S /Q "%tmpdir%"
mkdir "%tmpdir%"
git clone %git% "%tmpdir%"
cd /d %tmpdir%
echo.

echo Building...
goto execute

:execute
if NOT EXIST deps mkdir deps
git clone https://github.com/SkySwimmer/connective-http deps/connective-http
cmd /c java -cp gradle/wrapper/gradle-wrapper.jar org.gradle.wrapper.GradleWrapperMain serverbase

if NOT EXIST "%dir%\server" mkdir "%dir%\server"

robocopy /E /NFL /NDL /NJH /NJS /nc /ns /np build/gradleout/serverbase "%dir%\server"

if NOT EXIST "%dir%\libraries" mkdir "%dir%\libraries"
copy /Y build\gradleout\serverbase\centuria.jar "%dir%\libraries" >NUL
robocopy /E /NFL /NDL /NJH /NJS /nc /ns /np "%dir%\server\libs" "%dir%\libraries"

if NOT EXIST "%dir%\emulibs" mkdir "%dir%\emulibs"
copy /Y build\gradleout\serverbase\centuria.jar "%dir%\emulibs" >NUL
robocopy /E /NFL /NDL /NJH /NJS /nc /ns /np "%dir%\server\libs" "%dir%\emulibs"

:exitmeth
cd /d %dir%
rmdir /S /Q %tmpdir%
echo.
