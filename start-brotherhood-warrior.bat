@echo off
title Brotherhood Warrior Cricket Team Server
cd /d "%~dp0"
echo Starting Brotherhood Warrior Cricket Team App...
start "" http://localhost:3000
node server/index.js
pause
