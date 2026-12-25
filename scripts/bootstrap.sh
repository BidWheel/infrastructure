#!/bin/sh

set -eu

for service in identity marketplace notification catalog analytics; do
	echo "Provisioning ${service}_db"

	psql \
		-d postgres \
		-v ON_ERROR_STOP=1 \
		-v db="${service}_db" \
		-f /scripts/provision.sql
done

echo "Database provisioning completed"

