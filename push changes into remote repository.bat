@echo off

:setpath
set /p url=Enter remote Git URL: 
if "%url%"=="" goto setpath

set /p comments=Add some comments: 
if "%comments%"=="" (
set comments=automatic connection commit 
echo Setting comments to default value "%comments%"...
)


@echo on
git init
git remote add origin %url%
git branch -M main
git pull origin main
git add .
git commit -m "%comments%"
git push -u origin main

@echo off
pause