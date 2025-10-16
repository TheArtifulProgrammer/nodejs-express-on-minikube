# Deploy Node.js Express application on Kubernetes cluster (minikube)

## Prerequisites

- [Docker](https://docs.docker.com/engine/install/) or [Docker alternative - Colima](https://github.com/abiosoft/colima)
- [Minikube](https://minikube.sigs.k8s.io/docs/start/)
- [Helm](https://helm.sh/docs/intro/install/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [Node.js](https://nodejs.org/) (v18 or higher)

## Quick Start (Cloning this repository)

### 1. Install dependencies

```bash
npm install
```

### 2. Test locally

```bash
npm start
# Visit http://localhost:8080/data
```

### 3. Build project and deploy to Minikube

```bash
# Build the application (install production dependencies)
npm ci --only=production

# Start docker on system
# Start minikube
minikube start --driver=docker

# Enable docker env
eval $(minikube docker-env)

# Build docker image in minikube
docker build -t nodejs-express-on-minikube .

# Verify image
minikube image ls | grep nodejs-express-on-minikube

# Enable ingress addon
minikube addons enable ingress

# Verify ingress controller is running
kubectl get pods -n ingress-nginx

# Install and deploy helm chart
helm install mychart helmkubechart

# Verify deployment
kubectl get pods
kubectl get service
kubectl get ingress

# Add entry to /etc/hosts file
sudo sh -c 'echo "127.0.0.1  ytlecture.com" >> /etc/hosts'

# Verify entry
cat /etc/hosts

# Enable tunnel (run in separate terminal)
minikube tunnel

# Access the application
# Open browser: http://ytlecture.com/data
```

### 4. Cleanup

```bash
# Stop minikube
minikube stop

# Delete minikube cluster (optional)
minikube delete
```

## Starting from Scratch

### 1. Initialize Node.js project

```bash
npm init -y
npm install express
npm install --save-dev nodemon
```

### 2. Create index.js with Express server

Create the index.js file with the REST API endpoint.

### 3. Build and test locally

```bash
npm start
curl http://localhost:8080/data
```

### 4. Create Dockerfile

Use the provided Dockerfile for containerization.

### 5. Build Docker image

```bash
docker build -t nodejs-express-on-minikube .
docker run -p 8080:8080 nodejs-express-on-minikube
# Test: http://localhost:8080/data
```

### 6. Create Helm chart

```bash
helm create helmkubechart
```

### 7. Configure values.yaml

Update the following in `helmkubechart/values.yaml`:

```yaml
image:
  repository: nodejs-express-on-minikube
  pullPolicy: IfNotPresent
  tag: "latest"

service:
  type: ClusterIP
  port: 8080

ingress:
  enabled: true
  hosts:
    - host: ytlecture.com
      paths:
        - path: /
          pathType: Prefix
```

### 8. Deploy to Minikube

Follow steps from Quick Start section above.

## Useful Commands

```bash
# View logs
kubectl logs <pod-name>

# Describe pod
kubectl describe pod <pod-name>

# Port forward (alternative to ingress)
kubectl port-forward <pod-name> 8080:8080

# Update deployment
helm upgrade mychart helmkubechart

# Uninstall chart
helm uninstall mychart

# List all resources
kubectl get all

# Access minikube dashboard
minikube dashboard
```

## Endpoints

- **GET /data** - Returns "This message from Pod"
- **GET /health** - Health check endpoint

## Troubleshooting

### Pod not starting

```bash
kubectl describe pod <pod-name>
kubectl logs <pod-name>
```

### Image pull issues

```bash
# Make sure you're using minikube's docker daemon
eval $(minikube docker-env)
# Rebuild image
docker build -t nodejs-express-on-minikube .
```

### Ingress not working

```bash
# Check ingress is enabled
minikube addons list | grep ingress
# Check ingress controller pods
kubectl get pods -n ingress-nginx
# Verify tunnel is running
minikube tunnel
```
