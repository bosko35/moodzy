#!/bin/bash
cd /var/www/html
# Take ownership to install
sudo chown -R ubuntu:ubuntu .

# Install
export COMPOSER_ALLOW_SUPERUSER=1
composer install --no-dev --optimize-autoloader

# Artisan
php artisan key:generate
php artisan migrate --force --seed

# Give back to apache
sudo chown -R www-data:www-data .
sudo chmod -R 775 storage bootstrap/cache
echo "REAL_FIX_COMPLETE"
