# BidWheel Infrastructure

Shared local development infrastructure for BidWheel microservices.

## Requirements

- Git
- Docker Engine or Docker Desktop
- Docker Compose

## Getting Started

1. Clone the repository.

```bash
git clone https://github.com/BidWheel/infrastructure.git
cd infrastructure
```

2. Create the local environment configuration.

```bash
cp .env.example .env
```

3. Start the infrastructure.

```bash
docker compose up -d
```

4. Verify container status and database initialization.

```bash
docker compose ps -a
docker compose logs bootstrap
```

The PostgreSQL container should be healthy, and the bootstrap container should exit successfully with code 0.

## Databases

| Service | Database | Username |
|---|---|---|
| Identity | identity_db | identity_user |
| Marketplace | marketplace_db | marketplace_user |
| Notifications | notification_db | notification_user |
| Catalog | catalog_db | catalog_user |
| Analytics | analytics_db | analytics_user |

Each service has its own database and dedicated database user.

Database schemas and migrations are managed by the corresponding service repositories.

## Database Connection

For applications running locally, use:

- Host: `127.0.0.1`
- Port: `DB_PORT` from `.env`
- Database: corresponding service database
- Username: corresponding service user
- Password: corresponding password from `.env`

For containers connected to the infrastructure network, use `postgres:5432`.

Example connection URL:

```dotenv
DATABASE_URL=postgresql://identity_user:identity_local@127.0.0.1:5433/identity_db
```

Adjust the port and credentials according to your local configuration.

## Database Provisioning

Database provisioning is performed automatically by the bootstrap container.

To run provisioning manually:

```bash
docker compose run --rm bootstrap
```

The provisioning script is idempotent and preserves existing databases and users. Changing passwords in `.env` does not automatically update existing PostgreSQL passwords.

## Useful Commands

Start infrastructure:

```bash
docker compose up -d
```

Stop infrastructure:

```bash
docker compose down
```

View logs:

```bash
docker compose logs -f postgres
```

Access PostgreSQL:

```bash
docker compose exec postgres psql -U postgres
```

## Data Persistence

PostgreSQL data is stored in a named Docker volume and persists after container recreation.

**Warning:** Running `docker compose down -v` permanently removes the local database volume.

## Security

- Never commit `.env` files.
- Example credentials are intended for local development only.
- Each service must use its dedicated database credentials.
- Direct access to other service databases is prohibited.