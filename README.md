# Ingress with Automatic TLS using cert-manager and Let's Encrypt

This project demonstrates how to set up an Ingress controller with automatic TLS certificate provisioning using cert-manager and Let's Encrypt in a Kubernetes cluster (using kind for local testing).

## Purpose

- Deploy an NGINX Ingress controller.
- Install cert-manager and configure a ClusterIssuer for Let's Encrypt.
- Expose a test application via Ingress with HTTPS enabled.
- Validate the automatic certificate issuance and renewal.

## Technologies

- Kubernetes (kind)
- Ingress NGINX Controller
- cert-manager
- Let's Encrypt
- nip.io (wildcard DNS for local IPs)
- Docker (for test app)
- Git

## Prerequisites

- Docker, kind, kubectl installed.
- Git.

## Setup and Usage

### 1. Create a kind cluster

```bash
./scripts/create-cluster.sh
```

### 2. Install Ingress NGINX Controller

```
./ingress-nginx/install.sh
```

Wait for the controller to be ready:

```
kubectl wait --namespace ingress-nginx \
  --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller \
  --timeout=120s
```

### 3. Install cert-manager

```
./cert-manager/install.sh
```

Wait for cert-manager pods to be ready:

```
kubectl wait --namespace cert-manager \
  --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller \
  --timeout=120s
```

### 4. Create ClusterIssues

```
kubectl apply -f cert-manager/cluster-issuer-staging.yaml
kubectl apply -f cert-manager/cluster-issuer-prod.yaml
```

Verify:

```
kubectl get clusterissuer
```

Both should show READY=True.

### 5. Deploy the test application

```
kubectl apply -f app/echo-deployment.yaml
kubectl apply -f app/echo-service.yaml
```

### 6. Create the Ingress with TLS

```
kubectl apply -f app/echo-ingress-tls.yaml
```

### 7. Wait for the certificate to be issued

```
./scripts/wait-for-cert.sh echo-tls-staging
```

### 8. Test HTTPS access

```
curl -k https://echo.127.0.0.1.nip.io
```

### 9. Clean up

```
kind delete cluster
```
