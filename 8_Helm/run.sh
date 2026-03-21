helm install my-release ./ml-service-chart
helm upgrade my-release ./ml-service-chart --set image.tag=v2.0.0