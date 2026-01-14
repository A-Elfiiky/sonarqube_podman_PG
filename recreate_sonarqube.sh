#!/bin/bash
#systemctl --user enable --now podman.socket
#chmod 666 /run/user/58011/podman/podman.sock

SECRETS="sq-postgresql.secrets"

if [ ! -f "$SECRETS" ]; then
  echo "Error: File '$SECRETS' not found!"
  exit 1
fi
source $SECRETS

mkdir -p ./volume/sonarqube_data
mkdir -p ./volume/sonarqube_logs
mkdir -p ./volume/sonarqube_extensions
chmod a+w ./volume/sonarqube_data
chmod a+w ./volume/sonarqube_logs
chmod a+w ./volume/sonarqube_extensions

podman rm -f sonarqube
podman run -d \
  --name sonarqube \
  -p 9000:9000 \
  -e SONAR_JDBC_URL=jdbc:postgresql://$HOSTNAME:5432/sonarqube \
  -e SONAR_JDBC_USERNAME=sonar \
  -e SONAR_JDBC_PASSWORD=${POSTGRES_PASSWORD} \
  -e SONARQUBE_WEB_URL=http://$(hostname -A |sed 's/[[:space:]]*$//'):9000/ \
  -v ./volume/sonarqube_data:/opt/sonarqube/data:Z \
  -v ./volume/sonarqube_logs:/opt/sonarqube/logs:Z \
  -v ./volume/sonarqube_extensions:/opt/sonarqube/extensions:Z \
  --memory=2g \
  docker.io/sonarqube:25.10.0.114319-community