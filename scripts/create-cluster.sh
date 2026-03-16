#!/bin/bash
kind create cluster --config cluster/kind-config.yaml
kubectl cluster-info --context kind-kind