#!/bin/bash
CERT_NAME=$1
if [ -z "$CERT_NAME" ]; then
  echo "Usage: $0 <certificate-name>"
  exit 1
fi

echo "Waiting for certificate $CERT_NAME to become ready..."
while true; do
  STATUS=$(kubectl get certificate $CERT_NAME -o jsonpath='{.status.conditions[0].status}')
  if [ "$STATUS" == "True" ]; then
    echo "Certificate is ready!"
    break
  fi
  sleep 5
done