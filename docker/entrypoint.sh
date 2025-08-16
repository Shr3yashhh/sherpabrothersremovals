#!/bin/bash
set -e

php() {
  su root -c "php $*"
}

initialStuff() {
    php artisan optimize
    php artisan filament:optimize
}

initialStuff
exec /usr/bin/supervisord -c /etc/supervisor/conf.d/supervisord.conf
