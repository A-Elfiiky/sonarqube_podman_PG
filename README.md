# SonarQube Podman Setup

A containerized SonarQube deployment using Podman with PostgreSQL backend. This project provides shell scripts to manage SonarQube and its PostgreSQL database as rootless containers.

## 📋 Prerequisites

- Podman installed and configured
- Sufficient permissions to run rootless containers
- PostgreSQL secrets configured (see Configuration section)

## 🚀 Quick Start

1. **Configure secrets:**
   ```bash
   cp sq-postgresql.secrets.tpl sq-postgresql.secrets
   # Edit sq-postgresql.secrets with your credentials
   ```

2. **Start PostgreSQL database:**
   ```bash
   ./start_sq-postgresql.sh
   ```

3. **Start SonarQube:**
   ```bash
   ./start_sonarqube.sh
   ```

## 📁 Project Structure

- `start_sonarqube.sh` - Start SonarQube container
- `start_sq-postgresql.sh` - Start PostgreSQL container
- `stop_sonarqube.sh` - Stop SonarQube container
- `stop_sq-postgresql.sh` - Stop PostgreSQL container
- `recreate_sonarqube.sh` - Recreate SonarQube container
- `recreate_sq-postgresql.sh` - Recreate PostgreSQL container
- `backup_sq-postgresql.sh` - Backup PostgreSQL database
- `backup_volume.sh` - Backup volume data
- `sq-postgresql.secrets.tpl` - Template for database credentials

## 🔧 Configuration

Create a `sq-postgresql.secrets` file from the template:
- Set PostgreSQL username, password, and database name
- Ensure file permissions are restrictive (chmod 600)

## 💾 Backup & Recovery

**Backup PostgreSQL:**
```bash
./backup_sq-postgresql.sh
```

**Backup volumes:**
```bash
./backup_volume.sh
```

Backups are stored in the `backup/` directory (gitignored).

## 🛑 Stopping Services

```bash
./stop_sonarqube.sh
./stop_sq-postgresql.sh
```

## 🔄 Recreation

If you need to recreate containers (e.g., after configuration changes):
```bash
./recreate_sq-postgresql.sh
./recreate_sonarqube.sh
```

## 📂 Ignored Files

The following are excluded from version control:
- `backup/` - Backup files
- `volume*` - Volume data directories
- `*.secrets` - Credential files

## 🔐 Security Notes

- Never commit `*.secrets` files
- Use strong passwords for PostgreSQL
- Consider using Podman secrets for production
- Restrict file permissions on credential files