@echo off
setlocal enabledelayedexpansion

echo.
echo ========================================
echo Starting Photographer Assistant Project
echo ========================================
echo.

:: Step 1: Frontend Build
echo [1/3] Building frontend...
if not exist "frontend\node_modules\" (
    echo node_modules missing, installing...
    cd frontend && call npm install && cd ..
)

cd frontend && call npm run build && cd ..
if %ERRORLEVEL% neq 0 (
    echo Error: Frontend build failed!
    pause
    exit /b %ERRORLEVEL%
)

:: Step 2: Docker Compose
echo.
echo [2/3] Starting backend services and Nginx...
call docker-compose -f docker-compose.prod.yml --env-file .env.prod up -d --build
if %ERRORLEVEL% neq 0 (
    echo Error: Docker Compose failed!
    pause
    exit /b %ERRORLEVEL%
)

:: Step 3: Start Cloudflare Tunnel (in a separate minimized window so it survives)
echo.
echo [3/3] Starting Cloudflare Tunnel...
taskkill /F /IM cloudflared.exe >nul 2>&1
start "FotoMil Cloudflare Tunnel" /MIN cloudflared tunnel run fotomil

:: Wait for services to be ready
timeout /t 5 /nobreak > nul

echo.
echo ========================================
echo Project is running!
echo Local:  http://localhost
echo Domain: https://fotomil.xyz
echo Health: http://localhost/api/health
echo ========================================
echo.

pause
