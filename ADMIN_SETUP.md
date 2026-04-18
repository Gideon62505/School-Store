# Admin Setup Guide

## 🚀 Quick Setup Instructions

### Step 1: Run Migrations
First, make sure your database is set up and run the migrations:
```bash
php artisan migrate
```

### Step 2: Create Storage Link
Create a symbolic link for file uploads:
```bash
php artisan storage:link
```

### Step 3: Choose Your Admin Creation Method

## Method 1: Using Database Seeder (Recommended)
Run the seeder to create default admin and test users:
```bash
php artisan db:seed
```

**Default Admin Credentials:**
- Email: `admin@schoolstore.com`
- Password: `admin123`

**Default Test User:**
- Email: `user@schoolstore.com`
- Password: `user123`

## Method 2: Using Artisan Command
Create a custom admin user:
```bash
php artisan admin:create
```
Follow the prompts to enter name, email, and password.

Or create directly with options:
```bash
php artisan admin:create --name="Your Name" --email="your@email.com" --password="yourpassword"
```

## Method 3: Using Web Registration (Temporary)
1. Visit: `http://your-domain.com/admin/register`
2. Fill out the registration form
3. **Important:** Remove the registration routes after creating your admin!

To remove the temporary registration routes, delete these lines from `routes/web.php`:
```php
// Remove these lines after creating your first admin
Route::get('/admin/register', [App\Http\Controllers\AdminRegistrationController::class, 'showRegistrationForm'])->name('admin.register.form');
Route::post('/admin/register', [App\Http\Controllers\AdminRegistrationController::class, 'register'])->name('admin.register');
```

### Step 4: Access Admin Panel
1. Start your development server:
   ```bash
   php artisan serve
   ```

2. Login with your admin credentials at: `http://localhost:8000/login`

3. Access the admin panel at: `http://localhost:8000/admin/dashboard`

## 🔧 Admin Features

### Dashboard
- View statistics (products, categories, orders, users)
- Quick actions for common tasks
- Recent orders overview
- Low stock alerts

### Product Management
- Add new products with images
- Edit existing products
- Delete products
- View product inventory
- Low stock warnings

### Category Management
- Create product categories
- Edit category information
- Delete empty categories
- View category statistics

### Order Management
- View all orders
- Update order status
- View order details
- Track order history

### User Management
- View all registered users
- See user statistics
- Monitor user activity

## 🛡️ Security Notes

1. **Change Default Passwords**: If using the seeder, change the default admin password immediately
2. **Remove Registration Route**: After creating your admin, remove the temporary registration route
3. **Use Strong Passwords**: Always use strong, unique passwords for admin accounts
4. **Regular Backups**: Keep regular backups of your database

## 🎯 Next Steps

1. Create some product categories
2. Add your first products
3. Test the shopping flow
4. Customize the design as needed
5. Set up your production environment

## 📞 Need Help?

If you encounter any issues:
1. Check the Laravel logs: `storage/logs/laravel.log`
2. Ensure all migrations have run successfully
3. Verify file permissions for storage directory
4. Check that your web server can write to storage and bootstrap/cache directories