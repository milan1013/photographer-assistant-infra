@echo off
echo.
echo Stopping Photographer Assistant Project...
call docker-compose -f docker-compose.prod.yml --env-file .env.prod down
echo Project stopped.
pause
