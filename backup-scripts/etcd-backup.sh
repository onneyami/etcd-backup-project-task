#!/bin/sh
set -e

ETCD_ENDPOINT=${ETCD_ENDPOINT:-https://127.0.0.1:2379}
ETCD_CACERT=${ETCD_CACERT:-/etc/kubernetes/pki/etcd/ca.crt}
ETCD_CERT=${ETCD_CERT:-/etc/kubernetes/pki/etcd/server.crt}
ETCD_KEY=${ETCD_KEY:-/etc/kubernetes/pki/etcd/server.key}
BACKUP_DIR=${BACKUP_DIR:-/backup}
BACKUP_NAME="etcd-snapshot-$(date +%Y%m%d-%H%M%S).db"

echo "Creating etcd snapshot..."
etcdctl snapshot save "${BACKUP_DIR}/${BACKUP_NAME}" \
  --endpoints="${ETCD_ENDPOINT}" \
  --cacert="${ETCD_CACERT}" \
  --cert="${ETCD_CERT}" \
  --key="${ETCD_KEY}"

echo "Snapshot saved to ${BACKUP_DIR}/${BACKUP_NAME}"

find "${BACKUP_DIR}" -name "etcd-snapshot-*.db" -type f -mtime +7 -delete
echo "Old snapshots cleaned."