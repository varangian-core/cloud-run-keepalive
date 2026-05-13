.PHONY: setup-scheduler

# Required:
#   URI=https://your-service.run.app/healthz
#
# Optional:
#   JOB_NAME   (default: keep-alive-tick)
#   SCHEDULE   (default: */5 * * * *  — every 5 minutes)
#   LOCATION   (default: us-east1)
#   TIMEZONE   (default: America/New_York)

setup-scheduler:
	bash setup-scheduler.sh
