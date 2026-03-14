#!/bin/bash
kind create cluster --config kind-config.yaml
kubectl cluster-info --context kind-kind
kubectl get nodes
kubectl get pods --all-namespaces
kubectl get services --all-namespaces