# CSEB5143 DevOps Class Project
**Semester 2 2025/2026**

## Project Overview
A simple Node.js Express web application demonstrating a full DevOps pipeline:

**Git → Jenkins → Build Tool → Docker → Kubernetes**

---

## Application Endpoints

| Endpoint | Description |
|----------|-------------|
| `GET /` | Returns "Hello DevOps" message |
| `GET /health` | Returns app health/status check |
| `GET /info` | Returns app and course info |

---

## Tech Stack

- **App**: Node.js + Express
- **Version Control**: Git + GitHub
- **Build Tool**: npm
- **CI/CD**: Jenkins
- **Containerization**: Docker
- **Orchestration**: Kubernetes

---

## How to Run Locally

```bash
# Install dependencies
npm install

# Start the app
npm start

# App runs at http://localhost:3000
```

---

## Docker

```bash
# Build image
docker build -t student-app .

# Run container
docker run -p 3000:3000 student-app
```

---

## Jenkins Pipeline Stages

1. **Clone** – Pull source code from GitHub
2. **Build** – Run `npm install`
3. **Test** – Run test script
4. **Docker Build** – Build Docker image
5. **Run Container** – Deploy container on port 3000

---

## Kubernetes Deployment

```bash
# Apply deployment (2 replicas)
kubectl apply -f k8s/deployment.yaml

# Apply service (NodePort 30080)
kubectl apply -f k8s/service.yaml

# Check status
kubectl get pods
kubectl get services
```

---

## Project Structure

```
.
├── app.js              # Main Express application
├── package.json        # Node.js dependencies & scripts
├── Dockerfile          # Docker image definition
├── Jenkinsfile         # CI/CD pipeline definition
├── k8s/
│   ├── deployment.yaml # Kubernetes Deployment (2 replicas)
│   └── service.yaml    # Kubernetes Service (NodePort)
└── README.md
```
