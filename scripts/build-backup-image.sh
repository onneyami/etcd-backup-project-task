#!/bin/bash
docker build -t etcd-backup:latest backup-scripts/
kind load docker-image etcd-backup:latest