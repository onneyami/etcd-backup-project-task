#!/bin/sh
set -e

SNAPSHOT_FILE=$1
if [ -z "$SNAPSHOT_FILE" ]; then
    echo "Usage: $0 <snapshot-file>"
    exit 1
fi

RESTORE_DIR="/tmp/etcd-restore"
mkdir -p $RESTORE_DIR

etcdctl snapshot restore "$SNAPSHOT_FILE" \
  --data-dir=$RESTORE_DIR \
  --name etcd \
  --initial-cluster etcd=https://127.0.0.1:2380 \
  --initial-cluster-token etcd-cluster \
  --initial-advertise-peer-urls https://127.0.0.1:2380

echo "Snapshot restored to $RESTORE_DIR. To use, move data dir to /var/lib/etcd and restart etcd."