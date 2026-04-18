@echo off
echo ========================================
echo    ROUTE DEBUGGING SCRIPT
echo ========================================
echo.

echo 1. Clearing route cache...
php artisan route:clear

echo.
echo 2. Clearing config cache...
php artisan config:clear

echo.
echo 3. Clearing view cache...
php artisan view:clear

echo.
echo 4. Listing all routes...
php artisan route:list --name=products
php artisan route:list --name=categories

echo.
echo 5. Checking if models exist...
php artisan tinker --execute="echo 'Product model: ' . (class_exists('App\Models\Product') ? 'EXISTS' : 'MISSING'); echo PHP_EOL; echo 'Category model: ' . (class_exists('App\Models\Category') ? 'EXISTS' : 'MISSING'); echo PHP_EOL;"

echo.
echo ========================================
echo    DEBUG COMPLETE!
echo ========================================
echo.
echo Now test these URLs:
echo - http://localhost:8000/products
echo - http://localhost:8000/categories
echo.
pause