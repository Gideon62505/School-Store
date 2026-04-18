# 🗄️ Migration Order Guide

## ⚠️ Important: Migration Order for Foreign Keys

To avoid foreign key constraint errors, migrations must run in this specific order:

### 1. Base Tables (No Foreign Keys)
- ✅ `users` (already exists)
- ✅ `categories` (no dependencies)

### 2. Tables with Single Foreign Key
- ✅ `products` (depends on categories)
- ✅ `carts` (depends on users)
- ✅ `orders` (depends on users)

### 3. Junction/Pivot Tables (Multiple Foreign Keys)
- ✅ `cart_items` (depends on carts + products)
- ✅ `order_items` (depends on orders + products)

## 🚀 Migration Commands

### Fresh Migration (Recommended)
```bash
# This will drop all tables and recreate them in the correct order
php artisan migrate:fresh
```

### If you need to run migrations individually:
```bash
# Run in this exact order:
php artisan migrate --path=/database/migrations/0001_01_01_000000_create_users_table.php
php artisan migrate --path=/database/migrations/2025_08_19_210702_create_categories_table.php
php artisan migrate --path=/database/migrations/2025_08_19_210644_create_products_table.php
php artisan migrate --path=/database/migrations/2025_08_19_210609_create_carts_table.php
php artisan migrate --path=/database/migrations/2025_08_19_210624_create_orders_table.php
php artisan migrate --path=/database/migrations/2025_08_19_210732_create_cart_items_table.php
php artisan migrate --path=/database/migrations/2025_08_19_210721_create_order_items_table.php
```

## 🔧 Complete Setup Commands

```bash
# 1. Fresh migration
php artisan migrate:fresh

# 2. Seed with admin user and sample data
php artisan db:seed

# 3. Create storage link
php artisan storage:link

# 4. Start server
php artisan serve
```

## ✅ Database Structure Created

### Tables:
1. **users** - id, name, email, password, is_admin, timestamps
2. **categories** - id, name, image_url, timestamps
3. **products** - id, name, description, price, stock, category_id, image_url, timestamps
4. **carts** - id, user_id, timestamps
5. **orders** - id, user_id, total_amount, status, timestamps
6. **cart_items** - id, cart_id, product_id, quantity, timestamps
7. **order_items** - id, order_id, product_id, quantity, price, timestamps

### Relationships:
- User → hasOne(Cart), hasMany(Order)
- Category → hasMany(Product)
- Product → belongsTo(Category), hasMany(CartItem), hasMany(OrderItem)
- Cart → belongsTo(User), hasMany(CartItem)
- Order → belongsTo(User), hasMany(OrderItem)
- CartItem → belongsTo(Cart), belongsTo(Product)
- OrderItem → belongsTo(Order), belongsTo(Product)

## 🛠️ Troubleshooting

### If you get foreign key errors:
```bash
# Option 1: Fresh migration (recommended)
php artisan migrate:fresh

# Option 2: Rollback and retry
php artisan migrate:rollback --step=10
php artisan migrate
```

### Check migration status:
```bash
php artisan migrate:status
```

### If models aren't found:
```bash
composer dump-autoload
```