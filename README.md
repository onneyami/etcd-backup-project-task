# etcd Backup and Restore Automation for Kubernetes

This project provides a solution for automated backup of etcd in a Kubernetes cluster (tested with kind) and demonstrates the restore process.

## Purpose

- Automate etcd snapshots using Kubernetes CronJob.
- Store backups in a PersistentVolume.
- Optionally integrate with S3-compatible storage (MinIO).
- Provide restore script.

## Technologies

- etcdctl
- Kubernetes (kind)
- Docker
- Bash

## Prerequisites

- Docker, kind, kubectl installed.
- Git.

## Setup and Usage

### 1. Create a kind cluster

```bash
cd cluster
./create-cluster.sh
cd ..
```

### 2. Build the backup image and load it into kind

```
./scripts/build-backup-image.sh
```

### 3. Deploy the backup infrastructure

```
kubectl apply -f k8s/pvc.yaml
kubectl apply -f k8s/cronjob.yaml
```

### 4. Verify

Check that the CronJob exists:

```
kubectl get cronjob etcd-backup
```

Trigger a manual backup job:

```
kubectl create job --from=cronjob/etcd-backup manual-backup-1
```

Check logs:

```
kubectl logs job/manual-backup-1
```

List backups:

```
kubectl exec -it <backup-pod> -- ls -la /backup
```

### 5. Restore (manual process)

Choose a snapshot file from the PVC.

Run the restore script (requires etcdctl installed locally or in a pod).

Example:

```
# Copy snapshot from PVC to local machine (use kubectl cp)
kubectl cp default/<backup-pod>:/backup/etcd-snapshot-20250314-020001.db ./snapshot.db

# Run restore script (ensure etcdctl is installed)
./backup-scripts/etcd-restore.sh snapshot.db
```

The script will restore data to** **`/tmp/etcd-restore`. To recover the cluster, you need to replace the etcd data directory and restart etcd (advanced, refer to Kubernetes documentation).
