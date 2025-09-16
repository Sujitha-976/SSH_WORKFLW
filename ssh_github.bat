@echo off
echo ===== GitHub SSH Setup =====

:: Step 1: Generate SSH Key
echo Generating SSH key...
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"

:: Step 2: Open SSH Config for Editing
echo.
echo Add the following to the SSH config:
echo --------------------------------------
echo Host github.com
echo   User git
echo   IdentityFile ~/.ssh/id_rsa
echo --------------------------------------
echo.
pause
notepad %USERPROFILE%\.ssh\config

:: Step 3: Test SSH Connection
echo Testing GitHub SSH connection...
ssh -T git@github.com

:: Step 4: Clone Repository
echo Cloning GitHub repository...
git clone git@github.com:username/reponame.git

echo ===== GitHub Setup Completed =====
pause
