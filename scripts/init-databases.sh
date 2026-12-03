#!/bin/sh
# Runs once, on first start of an empty data directory (docker-entrypoint-initdb.d).
# Creates the application databases and users. Passwords come from the files written by secrets-init.
set -e

OPENPRIME_USER_PASSWORD="$(cat /secrets/openprime-user-password)"
KEYCLOAK_USER_PASSWORD="$(cat /secrets/keycloak-user-password)"

# Passwords reach SQL only as psql variables: :'password' quotes the value.
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
  -v password="$OPENPRIME_USER_PASSWORD" <<-EOSQL
CREATE DATABASE openprime;
CREATE USER openprime_user WITH PASSWORD :'password';
GRANT ALL PRIVILEGES ON DATABASE openprime TO openprime_user;
ALTER USER openprime_user CREATEDB;
EOSQL

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
  -v password="$KEYCLOAK_USER_PASSWORD" <<-EOSQL
CREATE DATABASE keycloak;
CREATE USER keycloak_user WITH PASSWORD :'password';
GRANT ALL PRIVILEGES ON DATABASE keycloak TO keycloak_user;
ALTER USER keycloak_user CREATEDB;
EOSQL

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "keycloak" <<-EOSQL
GRANT ALL ON SCHEMA public TO keycloak_user;
GRANT CREATE ON SCHEMA public TO keycloak_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO keycloak_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO keycloak_user;
EOSQL

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "openprime" <<-EOSQL
GRANT ALL ON SCHEMA public TO openprime_user;
GRANT CREATE ON SCHEMA public TO openprime_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO openprime_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO openprime_user;
EOSQL