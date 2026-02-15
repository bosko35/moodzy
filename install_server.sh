#!/bin/bash
mkdir -p moodzy_backend
tar -xf backend.tar -C moodzy_backend
sudo rm -rf /var/www/html/*
sudo cp -r moodzy_backend/* /var/www/html/
sudo cp moodzy_backend/.env.example /var/www/html/.env
sudo chown -R www-data:www-data /var/www/html
sudo chmod -R 777 /var/www/html/storage /var/www/html/bootstrap/cache
sudo mysql -e "CREATE DATABASE IF NOT EXISTS moodzy; CREATE USER IF NOT EXISTS 'moodzy'@'localhost' IDENTIFIED BY 'MoodzyPass123!'; GRANT ALL ON moodzy.* TO 'moodzy'@'localhost'; FLUSH PRIVILEGES;"
sudo sed -i 's/DB_DATABASE=laravel/DB_DATABASE=moodzy/' /var/www/html/.env
sudo sed -i 's/DB_USERNAME=root/DB_USERNAME=moodzy/' /var/www/html/.env
sudo sed -i 's/DB_PASSWORD=/DB_PASSWORD=MoodzyPass123!/' /var/www/html/.env
sudo sed -i 's/APP_URL=http:\/\/localhost/APP_URL=http:\/\/13.61.21.112/' /var/www/html/.env
sudo sed -i 's|DocumentRoot /var/www/html|DocumentRoot /var/www/html/public|' /etc/apache2/sites-available/000-default.conf
sudo a2enmod rewrite
sudo systemctl restart apache2
cd /var/www/html
export COMPOSER_ALLOW_SUPERUSER=1
composer install --no-dev --optimize-autoloader
php artisan key:generate
php artisan migrate --force --seed
echo "ALL_DONE_SUCCESS"
