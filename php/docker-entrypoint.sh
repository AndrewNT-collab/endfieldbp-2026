#!/bin/bash
set -e

echo "🚀 Starting Laravel container setup..."

# Step 1: Create Laravel project if not already present
if [ -z "$(find /var/www/html -mindepth 1 -not -path '/var/www/html/.gitkeep' -print -quit)" ]; then
  echo "📦 Creating Laravel project (fila-starter)..."
  composer create-project --prefer-dist raugadh/fila-starter:2.0 . --no-interaction
else
  echo "✅ Laravel project already exists. Skipping create-project."
fi

# Step 2: Create the .env file when it does not exist
if [ ! -f /var/www/html/.env ]; then
  echo "📄 Creating .env file with environment variables..."

  cat <<EOF > /var/www/html/.env
APP_NAME="${PROJECT_NAME}"
APP_ENV=local
APP_KEY=
APP_DEBUG=true
APP_TIMEZONE='Asia/Jakarta'
APP_URL="https://${PROJECT_NAME}.test"
ASSET_URL="https://${PROJECT_NAME}.test"
DEBUGBAR_ENABLED=false
ASSET_PREFIX=
# ASSET_PREFIX=/dev/kit/public example in case deployed inside a folder

APP_LOCALE=en
APP_FALLBACK_LOCALE=en
APP_FAKER_LOCALE=en_US

APP_MAINTENANCE_DRIVER=file
# APP_MAINTENANCE_STORE=database

PHP_CLI_SERVER_WORKERS=4

BCRYPT_ROUNDS=12

LOG_CHANNEL=stack
LOG_STACK=single
LOG_DEPRECATIONS_CHANNEL=null
LOG_LEVEL=debug

DB_CONNECTION=mariadb
DB_HOST=db
DB_PORT=3306
DB_DATABASE="${PROJECT_NAME}"
DB_USERNAME=root
DB_PASSWORD=p455w0rd

SESSION_DRIVER=database
SESSION_LIFETIME=120
SESSION_ENCRYPT=true
SESSION_PATH=/
SESSION_DOMAIN=null

BROADCAST_CONNECTION=log
FILESYSTEM_DISK=local
QUEUE_CONNECTION=database

CACHE_STORE=database
# CACHE_PREFIX=

MEMCACHED_HOST=127.0.0.1

REDIS_CLIENT=phpredis
REDIS_HOST=127.0.0.1
REDIS_PASSWORD=null
REDIS_PORT=6379

MAIL_MAILER=log
MAIL_SCHEME=null
MAIL_HOST=127.0.0.1
MAIL_PORT=2525
MAIL_USERNAME=null
MAIL_PASSWORD=null
MAIL_FROM_ADDRESS="hello@example.com"
MAIL_FROM_NAME="${APP_NAME}"

AWS_ACCESS_KEY_ID=
AWS_SECRET_ACCESS_KEY=
AWS_DEFAULT_REGION=us-east-1
AWS_BUCKET=
AWS_USE_PATH_STYLE_ENDPOINT=false

VITE_APP_NAME="${APP_NAME}"
EOF
fi

# Step 3: Wait for the database connection
DB_HOST=$(grep '^DB_HOST=' /var/www/html/.env | cut -d '=' -f2-)
DB_PORT=$(grep '^DB_PORT=' /var/www/html/.env | cut -d '=' -f2-)

DB_HOST=${DB_HOST:-db}
DB_PORT=${DB_PORT:-3306}

echo "⏳ Waiting for database at $DB_HOST:$DB_PORT..."

# Timeout after 30 attempts (approximately 1 minute)
RETRIES=30
until nc -z "$DB_HOST" "$DB_PORT"; do
  if [ "$RETRIES" -le 0 ]; then
    echo "❌ Timeout waiting for database. Exiting."
    exit 1
  fi
  echo "Waiting for DB..."
  sleep 2
  RETRIES=$((RETRIES - 1))
done

echo "✅ Database is ready!"

# Step 4: Install dependencies if they are not already installed
if [ ! -d /var/www/html/vendor ]; then
  echo "📦 Installing composer dependencies..."
  composer install --no-interaction --prefer-dist --optimize-autoloader
fi

# Step 5: Generate the application key if it is not already present
if ! grep -q "^APP_KEY=base64:" /var/www/html/.env; then
  echo "🔐 Generating Laravel app key..."
  php artisan key:generate --force
fi

# Step 6: Create required folders and set permissions
echo "🔧 Fixing permissions..."
mkdir -p /var/www/html/storage /var/www/html/bootstrap/cache
chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache
chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache

# Step 7: Run database migrations
echo "🗃️ Running migrations..."
php artisan migrate --force

# Step 7.1: Synchronize data from Arenyze API
echo "🌐 Synchronizing Items from Arenyze API..."
if php artisan arenyze:import-items; then
    echo "✅ Items synchronized."
else
    echo "⚠️ Items sync failed; continuing with existing data."
fi
echo "🏭 Synchronizing Machines from Arenyze API..."
if php artisan arenyze:import-machines; then
    echo "✅ Machines synchronized."
else
    echo "⚠️ Machines sync failed; continuing with existing data."
fi
echo "✅ Arenyze synchronization completed!"

# Step 8: Ensure the public storage symbolic link exists
echo "🔗 Ensuring public storage link..."
php artisan storage:link || true

# Step 9: Start cron once; the scheduler runs from /etc/cron.d/laravel-scheduler
echo "🕒 Starting cron service..."
service cron start

# Step 10: Export development variables from .env to the shell
ENV_FILE="/var/www/html/.env"
for VAR in XDEBUG PHP_IDE_CONFIG REMOTE_HOST; do
  if [ -z "${!VAR}" ] && [ -f "$ENV_FILE" ]; then
    VALUE=$(grep "^$VAR=" "$ENV_FILE" | cut -d '=' -f 2-)
    if [ -n "$VALUE" ]; then
      sed -i "/$VAR/d" ~/.bashrc
      echo "export $VAR=$VALUE" >> ~/.bashrc
    fi
  fi
done
. ~/.bashrc

# Step 11: Set the default remote host when it is not defined
if [ -z "$REMOTE_HOST" ]; then
  REMOTE_HOST="host.docker.internal"
  sed -i '/REMOTE_HOST/d' ~/.bashrc
  echo "export REMOTE_HOST=\"$REMOTE_HOST\"" >> ~/.bashrc
  . ~/.bashrc
fi

# Step 12: Enable or disable Xdebug using Xdebug 3 settings
XDEBUG_EXTENSION_CONFIG="/usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini"
XDEBUG_SETTINGS_CONFIG="/usr/local/etc/php/conf.d/99-xdebug-settings.ini"
CRON_CONFIG="/etc/cron.d/laravel-scheduler"

if [ "${XDEBUG:-false}" = "true" ]; then
  echo "🐞 Enabling Xdebug..."

  if [ ! -f "$XDEBUG_EXTENSION_CONFIG" ]; then
    docker-php-ext-enable xdebug
  fi

  if [ -f "$CRON_CONFIG" ]; then
    sed -i '/^PHP_IDE_CONFIG=/d' "$CRON_CONFIG"
    if [ -n "$PHP_IDE_CONFIG" ]; then
      sed -i "1i PHP_IDE_CONFIG=$PHP_IDE_CONFIG" "$CRON_CONFIG"
    fi
  fi

  cat > "$XDEBUG_SETTINGS_CONFIG" <<EOF
xdebug.mode=debug
xdebug.start_with_request=yes
xdebug.client_host=$REMOTE_HOST
xdebug.client_port=9003
EOF
else
  echo "🔧 Disabling Xdebug..."
  if [ -f "$CRON_CONFIG" ]; then
    sed -i '/^PHP_IDE_CONFIG=/d' "$CRON_CONFIG"
  fi
  rm -f "$XDEBUG_EXTENSION_CONFIG" "$XDEBUG_SETTINGS_CONFIG"
fi

echo "✅ Laravel container setup complete. Ready to serve!"

exec "$@"
