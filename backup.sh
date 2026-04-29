#!/bin/bash
set -e

export AWS_ACCESS_KEY_ID="MINIO_ACCESS_KEY"
export AWS_SECRET_ACCESS_KEY="MINIO_SECRET_KEY"
export RESTIC_REPOSITORY="s3:http://IP_MINIO:9000/backups-docker"
export RESTIC_PASSWORD="strong_password"

restic init

restic backup /var/lib/docker/volumes

#restic forget \
#  --keep-daily 7 \
#  --keep-weekly 4 \
#  --keep-monthly 6 \
#  --prune
