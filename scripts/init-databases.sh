#!/bin/sh
# Runs once, on first start of an empty data directory (docker-entrypoint-initdb.d).
# Creates the application databases and their owners. Passwords come from the files written by secrets-init.
set -e

OPENPRIME_USER_PASSWORD="$(cat /secrets/openprime-user-password)"
KEYCLOAK_USER_PASSWORD="$(cat /secrets/keycloak-user-password)"

# Passwords reach SQL only as psql variables: :'password' quotes the value.
# Each user owns its database. Since PostgreSQL 15 only the database owner may create
# objects in the public schema, so ownership is all the privileges the services need.
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
  -v password="$OPENPRIME_USER_PASSWORD" <<-EOSQL
CREATE USER openprime_user WITH PASSWORD :'password';
CREATE DATABASE openprime OWNER openprime_user;
EOSQL

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
  -v password="$KEYCLOAK_USER_PASSWORD" <<-EOSQL
CREATE USER keycloak_user WITH PASSWORD :'password';
CREATE DATABASE keycloak OWNER keycloak_user;
EOSQL