#!/bin/bash
#systemctl --user enable --now podman.socket
#chmod 666 /run/user/58011/podman/podman.sock

SECRETS="sq-postgresql.secrets"

if [ ! -f "$SECRETS" ]; then
  echo "Error: File '$SECRETS' not found!"
  exit 1
fi
source $SECRETS

mkdir -p ./volume/sq-postgresql-data
chmod a+w ./volume/sq-postgresql-data

podman rm -f sq-postgresql
podman run -d \
  --name sq-postgresql \
  -e POSTGRES_USER=sonar \
  -e POSTGRES_PASSWORD=${POSTGRES_PASSWORD} \
  -e POSTGRES_DB=sonarqube \
  -p 5432:5432 \
  --memory=2g \
  -v ./volume/sq-postgresql-data:/var/lib/postgresql/data:Z \
  docker.io/library/postgres:15