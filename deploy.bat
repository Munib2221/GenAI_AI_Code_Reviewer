@echo off
REM Deploy AI Code Reviewer to GHCR
REM This script helps you deploy your project to GitHub Container Registry

setlocal enabledelayedexpansion

echo.
echo ====================================================
echo    AI Code Reviewer - GHCR Deployment Helper
echo ====================================================
echo.

cd /d "%~dp0"

echo [1/4] Checking git status...
git status --short

echo.
echo [2/4] Staging Docker and CI/CD files...
git add Dockerfile .dockerignore docker-compose.yml .github/ DOCKER_CICD.md SETUP_INSTRUCTIONS.md CI_CD_CHECKLIST.md 2>nul

echo.
echo [3/4] Git status after staging:
git status

echo.
echo [4/4] Ready to commit and push!
echo.
echo Next steps:
echo   1. Review the changes above
echo   2. Run: git commit -m "feat: Add Docker and CI/CD configuration"
echo   3. Run: git push -u origin main
echo   4. Go to: https://github.com/UmerShahmeerAhmad/GenAI_Mid-Project/actions
echo   5. Wait for workflow to complete
echo.
echo Your image will be at:
echo   ghcr.io/UmerShahmeerAhmad/GenAI_Mid-Project:latest
echo.
