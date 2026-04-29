#!/bin/bash
set -euo pipefail

export AWS_ACCESS_KEY_ID="MINIO_USERNAME"
export AWS_SECRET_ACCESS_KEY="MINIO_PASSWORD"
export RESTIC_REPOSITORY="s3:http://IP_MINIO:9000/backups-docker"
export RESTIC_PASSWORD="strong_password"

RESTORE_TARGET="/root/restore"

echo "Snapshorts disponibles :"
restic snapshots

echo ""
read -rp "ID du snapshort à restaurer (ou 'latest') : " SNAPSHOT_ID

if [ -z "$SNAPSHOT_ID" ]; then
        echo "Snapshot vide, arrêt."
        exit 1
fi

mkdir -p "$RESTORE_TARGET"

echo "Restauration du snapshot $SNAPSHOT_ID vers $RESTORE_TARGET..."
restic restore "$SNAPSHOT_ID" --target "$RESTORE_TARGET"

echo ""
echo "Restauration terminée."
echo "Fichiers restaurés dans : $RESTORE_TARGET"
echo ""
echo "Pour remettre les volumes Docker :"
echo "1. arrêter les conteneurs"
echo "2. copier les volumes restaurés vers /var/lib/docker/volumes"
echo "3. relancer Docker"
