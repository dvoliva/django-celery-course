#!/bin/sh

echo "Starting Django server..."
python manage.py migrate

exec "$@"
