#!/bin/sh
set -e

# Ensure required writable directories exist (important when named volumes mount over storage)
mkdir -p \
    /var/www/html/storage/app/public \
    /var/www/html/storage/framework/cache \
    /var/www/html/storage/framework/sessions \
    /var/www/html/storage/framework/views \
    /var/www/html/storage/logs \
    /var/www/html/bootstrap/cache

# Ensure Apache's user (www-data) owns writable Laravel directories
chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache

# Recreate public/storage -> storage/app/public symlink inside Linux
php artisan storage:link --force

# Cache configuration, routes, events, and Blade views using runtime env vars
php artisan optimize

# Replace this shell process with Apache (CMD from Dockerfile) as PID 1
exec "$@"