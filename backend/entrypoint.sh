#!/bin/sh
set -e

# Миграции и сбор статики выполняются при каждом старте контейнера
python manage.py migrate --noinput
python manage.py collectstatic --noinput

# Статика backend кладётся в volume static (смонтирован в /backend_static)
mkdir -p /backend_static/static
cp -r /app/collected_static/. /backend_static/static/

exec "$@"
