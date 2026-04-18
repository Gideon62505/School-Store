@echo off
echo ========================================
echo    NAVIGATION FIX SCRIPT
echo ========================================
echo.

echo 1. Clearing all caches...
php artisan route:clear
php artisan config:clear
php artisan view:clear
php artisan cache:clear

echo.
echo 2. Seeding database if empty...
php artisan db:seed --class=AdminUserSeeder
php artisan db:seed --class=SampleDataSeeder

echo.
echo 3. Creating storage link...
php artisan storage:link

echo.
echo 4. Optimizing application...
php artisan optimize

echo.
echo 5. Testing routes...
php artisan route:list --name=products
php artisan route:list --name=categories

echo.
echo ========================================
echo    FIX COMPLETE!
echo ========================================
echo.
echo Test these URLs:
echo - Home: http://localhost:8000/
echo - Products: http://localhost:8000/products  
echo - Categories: http://localhost:8000/categories
echo.
echo Admin Login:
echo - Email: admin@schoolstore.com
echo - Password: admin123
echo.
echo Now run: php artisan serve
echo.
pause