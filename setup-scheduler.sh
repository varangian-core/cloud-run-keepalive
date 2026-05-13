#!/usr/bin/env bash
set -euo pipefail

# Required
URI="${URI:?Set URI to the endpoint to ping, e.g. URI=https://your-service.run.app/healthz}"

# Optional overrides
JOB_NAME="${JOB_NAME:-keep-alive-tick}"
SCHEDULE="${SCHEDULE:-*/5 * * * *}"
LOCATION="${LOCATION:-us-east1}"
TIMEZONE="${TIMEZONE:-America/New_York}"

gcloud services enable cloudscheduler.googleapis.com --quiet

if gcloud scheduler jobs describe "$JOB_NAME" --location="$LOCATION" &>/dev/null; then
  echo "Job already exists — updating..."
  gcloud scheduler jobs update http "$JOB_NAME" \
    --schedule="$SCHEDULE" \
    --uri="$URI" \
    --http-method=GET \
    --location="$LOCATION" \
    --time-zone="$TIMEZONE"
else
  echo "Creating scheduler job..."
  gcloud scheduler jobs create http "$JOB_NAME" \
    --schedule="$SCHEDULE" \
    --uri="$URI" \
    --http-method=GET \
    --location="$LOCATION" \
    --time-zone="$TIMEZONE"
fi

echo ""
echo "Done. Job status:"
gcloud scheduler jobs describe "$JOB_NAME" --location="$LOCATION" \
  --format="table(name,schedule,state,lastAttemptTime)"
