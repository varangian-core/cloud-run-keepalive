# cloud-run-keepalive

Zero-infra keep-alive pinger for Cloud Run via Google Cloud Scheduler. No containers, no servers — just a single `gcloud` job that pings your endpoint on a schedule to prevent cold-starts.

## Quick start

```sh
URI=https://your-service.run.app/healthz \
  bash <(curl -fsSL https://raw.githubusercontent.com/varangian-core/cloud-run-keepalive/main/setup-scheduler.sh)
```

Or pull the Makefile:

```sh
curl -fsSL https://raw.githubusercontent.com/varangian-core/cloud-run-keepalive/main/Makefile -o Makefile
curl -fsSL https://raw.githubusercontent.com/varangian-core/cloud-run-keepalive/main/setup-scheduler.sh -o setup-scheduler.sh
URI=https://your-service.run.app/healthz make setup-scheduler
```

## Configuration

| Variable   | Default           | Description                   |
|------------|-------------------|-------------------------------|
| `URI`      | *(required)*      | Endpoint to ping              |
| `JOB_NAME` | `keep-alive-tick` | Cloud Scheduler job name      |
| `SCHEDULE` | `*/5 * * * *`     | Cron expression (every 5 min) |
| `LOCATION` | `us-east1`        | GCP region                    |
| `TIMEZONE` | `America/New_York`| Scheduler timezone            |

## Test immediately

```sh
gcloud scheduler jobs run keep-alive-tick --location=us-east1
```

## Requirements

- `gcloud` CLI authenticated with a project that has billing enabled
- Cloud Scheduler API (the script enables it automatically)
- Free tier: 3 jobs/month at no cost
