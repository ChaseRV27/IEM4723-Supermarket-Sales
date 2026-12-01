# Supermarket Sales Analytics System

ZAC Analysts — IEM 4723, Oklahoma State University.
Team: Chase Vining, Zachary Pontikes, Abbey Hagen.

Streamlit dashboard backed by PostgreSQL with branch and product filters,
sales metrics, customer ratings, and charts.

## Start from a fresh clone

Install Git and Docker Desktop. Start Docker Desktop's Linux engine.
Docker Compose v2 and internet access for the initial build are required.

```sh
git clone https://github.com/ChaseRV27/IEM4723-Supermarket-Sales.git
cd IEM4723-Supermarket-Sales
docker compose up -d
```

Open http://localhost:8501 after startup. The first build can take several minutes.

## Credentials and services

Compose creates database `supermarket_sales` and user `supermarket_user`.
Its newly defined local demonstration password is `local-demo-only-change-me`.
This public demo value is not a teammate's existing password. For a private
password, copy `.env.example` to `.env` and replace its value before first
startup. `.env` is excluded from Git and the Docker build. Both services use
the same value. Do not use the demo password for a shared deployment.
Changing `.env` does not reset a password in an existing database volume.

- `db`: official `postgres:17` image from Docker Hub; internal port 5432,
  no host port published. `postgres_data` persists database data.
- `dashboard`: builds locally from the root `Dockerfile` and root build
  context; connects to `db:5432` on the default Compose network.
  Streamlit is published at `127.0.0.1:8501`.
- SQL mounts read-only at `/project-database`, included data at `/project-data`,
  and `init.sql` at `/docker-entrypoint-initdb.d/init.sql`.
- On a new empty database volume, initialization creates tables and branches,
  imports the included CSV, and loads the sales table. No manual download is
  required. Initialization does not repeat on an existing volume.
- The dashboard waits for a database healthcheck including 1,000 sales rows.
  Its own healthcheck probes Streamlit, not the correctness of charts.

## Verify

```sh
docker compose ps
docker compose logs db
docker compose exec -T db psql -U supermarket_user -d supermarket_sales -c "SELECT COUNT(*) AS transactions FROM sales; SELECT COUNT(*) AS branches FROM branches;"
docker compose exec -T db psql -v ON_ERROR_STOP=1 -U supermarket_user -d supermarket_sales -f /project-database/analysis.sql
```

Expected counts: 1,000 transactions and 3 branches. Record actual results.
In the browser, confirm database connection success and 1,000 records, then
change a branch, change a product, and combine filters. Verify metrics and
charts respond to each interaction.

## Stop and test isolation

```sh
docker compose down
```

This preserves database data. Do not delete important existing volumes.
For an empty-volume test, use a fresh clone and a unique project name:

```sh
docker compose -p zac-fresh-test up -d --build
```

Choose a new project name each time to avoid reusing an existing volume.
Use that same `-p` value for verification and shutdown. Stop any dashboard
already using port 8501 before starting this test.

## Data, images, and test status

Source: https://www.kaggle.com/datasets/faresashraf1001/supermarket-sales
The CSV is included at `Data/SuperMarket Analysis.csv`. `Data/README.md`
documents its 17 columns and inspection findings.

PostgreSQL is hosted on Docker Hub as `postgres:17`. The dashboard uses
`python:3.12-slim` as its base and builds locally; no published application
registry image is claimed.

Compose configuration validation does not prove successful runtime behavior.
Record container startup, SQL output, and browser tests before claiming
fresh-clone reproducibility has passed.

## Recorded verification

See docs/verification.md for successful local initialization, the five SQL results, and three verified dashboard filter interactions. A fresh clone of the pushed configuration still needs a separate runtime check.
