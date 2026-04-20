@echo off
REM HireNest Docker Management Script for Windows

if "%1"=="start" (
    echo 🚀 Starting HireNest with Docker Compose...
    docker-compose up -d --build
    echo ✅ Services started!
    echo 📱 Frontend: http://localhost:3000
    echo 🔧 Backend: http://localhost:8080
    echo 🗄️  Database: localhost:5432
    goto :eof
)

if "%1"=="stop" (
    echo 🛑 Stopping HireNest services...
    docker-compose down
    echo ✅ Services stopped!
    goto :eof
)

if "%1"=="restart" (
    echo 🔄 Restarting HireNest services...
    docker-compose down
    docker-compose up -d --build
    echo ✅ Services restarted!
    goto :eof
)

if "%1"=="logs" (
    echo 📋 Showing logs...
    docker-compose logs -f
    goto :eof
)

if "%1"=="logs-backend" (
    echo 📋 Showing backend logs...
    docker-compose logs -f backend
    goto :eof
)

if "%1"=="logs-frontend" (
    echo 📋 Showing frontend logs...
    docker-compose logs -f frontend
    goto :eof
)

if "%1"=="logs-db" (
    echo 📋 Showing database logs...
    docker-compose logs -f db
    goto :eof
)

if "%1"=="shell-backend" (
    echo 🐚 Opening backend shell...
    docker-compose exec backend sh
    goto :eof
)

if "%1"=="shell-frontend" (
    echo 🐚 Opening frontend shell...
    docker-compose exec frontend sh
    goto :eof
)

if "%1"=="shell-db" (
    echo 🐚 Opening database shell...
    docker-compose exec db psql -U postgres -d hirenest
    goto :eof
)

if "%1"=="clean" (
    echo 🧹 Cleaning up Docker resources...
    docker-compose down -v
    docker system prune -f
    echo ✅ Cleanup completed!
    goto :eof
)

if "%1"=="prod" (
    echo 🚀 Starting HireNest in production mode...
    docker-compose -f docker-compose.prod.yml up -d --build
    echo ✅ Production services started!
    goto :eof
)

if "%1"=="prod-stop" (
    echo 🛑 Stopping production services...
    docker-compose -f docker-compose.prod.yml down
    echo ✅ Production services stopped!
    goto :eof
)

echo HireNest Docker Management Script for Windows
echo.
echo Usage: %0 {start^|stop^|restart^|logs^|logs-backend^|logs-frontend^|logs-db^|shell-backend^|shell-frontend^|shell-db^|clean^|prod^|prod-stop}
echo.
echo Commands:
echo   start         - Start all services
echo   stop          - Stop all services
echo   restart       - Restart all services
echo   logs          - Show all logs
echo   logs-backend  - Show backend logs
echo   logs-frontend - Show frontend logs
echo   logs-db       - Show database logs
echo   shell-backend - Open backend container shell
echo   shell-frontend- Open frontend container shell
echo   shell-db      - Open database shell
echo   clean         - Clean up Docker resources
echo   prod          - Start production services
echo   prod-stop     - Stop production services 