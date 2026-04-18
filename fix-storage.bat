@echo off
echo Creating storage directories...
mkdir public\storage 2>nul
mkdir storage\app\public 2>nul
mkdir storage\app\public\products 2>nul
mkdir storage\app\public\categories 2>nul

echo Creating storage link...
php artisan storage:link

echo Storage setup complete!
pause