# Database Setup Guide

## 🗄️ Complete Database Recreation

### Step 1: Reset Database
```bash
# Drop all tables and recreate
php artisan migrate:fresh
```

### Step 2: Run Migrations
```bash
# Run all migrations
php artisan migrate
```

### Step 3: Create Storage Link
```bash
# Create symbolic link for file uploads
php artisan storage:link
```

### Step 4: Seed Database (Optional)
```bash
# Create admin user and sample data
php artisan db:seed
```

## 📋 Database Structure

### Tables Created:

1. **users**
   - id, name, email, password, is_admin, timestamps

2. **categories**
   - id, name, image_url, timestamps

3. **products**
   - id, name, description, price, stock, category_id, image_url, timestamps

4. **carts**
   - id, user_id, timestamps

5. **cart_items**
   - id, cart_id, product_id, quantity, timestamps

6. **orders**
   - id, user_id, total_amount, status, timestamps

7. **order_items**
   - id, order_id, product_id, quantity, price, timestamps

## 🔧 Model Relationships

### User Model
- hasOne(Cart)
- hasMany(Order)

### Category Model
- hasMany(Product)

### Product Model
- belongsTo(Category)
- hasMany(CartItem)
- hasMany(OrderItem)

### Cart Model
- belongsTo(User)
- hasMany(CartItem)

### CartItem Model
- belongsTo(Cart)
- belongsTo(Product)

### Order Model
- belongsTo(User)
- hasMany(OrderItem)

### OrderItem Model
- belongsTo(Order)
- belongsTo(Product)

## 🚀 Quick Start Commands

```bash
# Complete setup from scratch
php artisan migrate:fresh
php artisan db:seed
php artisan storage:link
php artisan serve
```

## 🔐 Default Admin Credentials
After running the seeder:
- Email: admin@schoolstore.com
- Password: admin123

## ✅ Verification Steps

1. Check if all tables exist:
   ```sql
   SHOW TABLES;
   ```

2. Verify admin user:
   ```sql
   SELECT * FROM users WHERE is_admin = 1;
   ```

3. Test relationships by creating sample data through the admin panel.

## 🛠️ Troubleshooting

### If migrations fail:
```bash
php artisan migrate:rollback --step=10
php artisan migrate:fresh
```

### If foreign key constraints fail:
```bash
php artisan migrate:fresh --seed
```

### Check migration status:
```bash
php artisan migrate:status
```