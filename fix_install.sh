#!/bin/bash
# Adding Swap for Composer
sudo fallocate -l 1G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
sudo apt update
sudo apt install -y unzip zip

cd /var/www/html
export COMPOSER_ALLOW_SUPERUSER=1
# Try install
composer install --no-dev --optimize-autoloader

# Retry Artisan
php artisan key:generate
php artisan migrate --force --seed
echo "FIX_COMPLETE"
