@echo off
echo ===== AWS CodeCommit SSH Setup =====

:: Step 1: Generate SSH Key
echo Generating SSH key...
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"

:: Step 2: Open SSH Config for Editing
echo.
echo Add the following to the SSH config:
echo --------------------------------------
echo Host git-codecommit.*.amazonaws.com
echo   User <SSH-Key-ID-From-IAM>
echo   IdentityFile ~/.ssh/id_rsa
echo --------------------------------------
echo.
pause
notepad %USERPROFILE%\.ssh\config

:: Step 3: Test SSH Connection
echo Testing AWS SSH connection...
ssh git-codecommit.us-east-1.amazonaws.com

:: Step 4: Clone Repository
echo Cloning AWS CodeCommit repository...
git clone ssh://git-codecommit.us-east-1.amazonaws.com/v1/repos/MyRepo

echo ===== AWS CodeCommit Setup Completed =====
pause
