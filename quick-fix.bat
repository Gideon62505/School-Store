@echo off
echo ========================================
echo    SCHOOL STORE QUICK FIX SCRIPT
echo ========================================
echo.

echo 1. Seeding database with sample data...
php artisan db:seed --class=AdminUserSeeder
php artisan db:seed --class=SampleDataSeeder

echo.
echo 2. Creating storage link for images...
php artisan storage:link

echo.
echo 3. Clearing application cache...
php artisan config:clear
php artisan route:clear
php artisan view:clear

echo.
echo 4. Creating storage directories...
mkdir public\storage 2>nul
mkdir storage\app\public 2>nul
mkdir storage\app\public\products 2>nul
mkdir storage\app\public\categories 2>nul

echo.
echo ========================================
echo    SETUP COMPLETE!
echo ========================================
echo.
echo Admin Login:
echo Email: admin@schoolstore.com
echo Password: admin123
echo.
echo Regular User:
echo Email: user@schoolstore.com  
echo Password: user123
echo.
echo Now run: php artisan serve
echo Then visit: http://localhost:8000
echo.
pause