#!/bin/sh
# Generates one secret per file in /secrets on first start.
# Idempotent: an existing non-empty file is kept, so passwords survive restarts.
set -eu

dir=/secrets

gen() {
  file="$dir/$1"
  if [ -s "$file" ]; then
    echo "keep   $1"
    return
  fi
  head -c "$2" /dev/urandom | od -An -vtx1 | tr -d ' \n' > "$file"
  [ -s "$file" ] || { echo "failed to generate $1" >&2; exit 1; }
  chmod 0444 "$file"
  echo "create $1"
}

gen postgres-password 24
gen openprime-user-password 24
gen keycloak-user-password 24
gen keycloak-admin-password 24
gen service-token 24
gen credentials-encryption-key 32