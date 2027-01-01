#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP_DIR="$(mktemp -d)"
cleanup() { rm -rf "$TMP_DIR"; }
trap cleanup EXIT

command -v php >/dev/null 2>&1 || { echo "PHP is required (8.3+)." >&2; exit 1; }
command -v composer >/dev/null 2>&1 || { echo "Composer 2 is required." >&2; exit 1; }
command -v npm >/dev/null 2>&1 || { echo "Node.js and npm are required." >&2; exit 1; }
command -v rsync >/dev/null 2>&1 || { echo "rsync is required. Install rsync and rerun." >&2; exit 1; }

PHP_VERSION="$(php -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;')"
if [ "$(php -r 'echo version_compare(PHP_VERSION, "8.3.0", ">=") ? "yes" : "no";')" != "yes" ]; then
  echo "Laravel 13 requires PHP 8.3 or newer. Detected PHP $PHP_VERSION." >&2
  exit 1
fi

if [ -f "$ROOT/composer.json" ]; then
  echo "A composer.json already exists. Refusing to overwrite an existing application." >&2
  exit 1
fi

echo "Creating a clean Laravel 13 application..."
composer create-project "laravel/laravel:^13.0" "$TMP_DIR/app" --no-interaction

echo "Copying framework files into the Booksknot repository..."
rsync -a \
  --exclude='.git/' \
  --exclude='README.md' \
  --exclude='docs/' \
  --exclude='scripts/' \
  --exclude='.github/' \
  "$TMP_DIR/app/" "$ROOT/"

cd "$ROOT"

echo "Installing Livewire..."
composer require livewire/livewire --no-interaction

echo "Installing frontend dependencies..."
npm install

if [ ! -f .env ]; then
  cp .env.example .env
fi

php artisan key:generate

echo
echo "Laravel 13 + Livewire scaffold is ready."
echo "Next: configure PostgreSQL in .env, then run:"
echo "  php artisan migrate"
echo "  npm run build"
echo "  php artisan serve"
echo
echo "Review all generated files and commit composer.lock and package-lock.json."
