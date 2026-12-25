#!/bin/sh

set -eu

for service in identity marketplace notification catalog analytics; do
    prefix=$(printf '%s' "$service" | tr '[:lower:]' '[:upper:]')

    db_password=$(printenv "${prefix}_DB_PASSWORD" || true)

    : "${db_password:?Missing password for ${service}}"

    export db_password

    echo "Provisioning ${service}_db"

    psql \
        -d postgres \
        -v ON_ERROR_STOP=1 \
        -v db="${service}_db" \
        -v db_user="${service}_user" \
        -f /scripts/provision.sql
done

echo "Database provisioning completed"

