@echo off
setlocal
chcp 65001 >nul
pushd "%~dp0" || exit /b 1
set "target=root@192.168.6.1"
set "stage=/tmp/hdu-dorm-%RANDOM%-%RANDOM%"
set "bundle=HDU-SRun-Dorm-ARM64.tar.gz"
set "hash=a817d617787118336477ad826bd9ae0d5aeb4f051b039795af16b5baa0779b75"
echo Uninstall HDU dorm SRun on %target%
echo Verify the SSH host key on first use. Two SSH logins may be required.
if not exist "%bundle%" goto failed
where ssh.exe >nul 2>&1 || goto failed
ssh.exe -T "%target%" "umask 077; mkdir %stage% && cat > %stage%/bundle.tar.gz" < "%bundle%"
if errorlevel 1 goto failed
ssh.exe -t "%target%" "cd %stage% && echo '%hash%  bundle.tar.gz' | sha256sum -c - && tar -xzf bundle.tar.gz && sh hdu-dorm/uninstall.sh"
if errorlevel 1 goto failed
echo Done.
popd
pause
exit /b 0
:failed
echo Operation stopped. Check the output above and README.txt.
popd
pause
exit /b 1
