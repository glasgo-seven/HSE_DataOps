helm install release-v1 ./my-chart

helm install release-v2 ./my-chart \
  --set image.tag="1.25" \
  --set resources.limits.cpu="200m" \
  --set resources.limits.memory="256Mi" \
  --set resources.requests.cpu="100m" \
  --set resources.requests.memory="128Mi"

helm install release-v3 ./my-chart \
  --set ingress.enabled=true \
  --set ingress.hosts[0].host="my-app.local"

helm list
kubectl get pods
kubectl get ingress