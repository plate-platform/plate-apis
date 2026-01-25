# Plate APIs

This repository contains all the backend API services for the Plate Platform as Git submodules.

## 📦 Services

| Service | Description | Repository |
|---------|-------------|------------|
| **assure** | Test automation service | [assure-api](https://github.com/plate-platform/assure-api) |
| **flows** | CI/CD pipelines service | [flows-api](https://github.com/plate-platform/flows-api) |
| **origin** | Infrastructure management service | [origin-api](https://github.com/plate-platform/origin-api) |
| **plate-auth** | Shared authentication module | [plate-auth-common](https://github.com/plate-platform/plate-auth-common) |
| **workloads** | Workload management service | [workloads-api](https://github.com/plate-platform/workloads-api) |

## 🚀 Quick Start

### Clone with Submodules

```bash
git clone --recurse-submodules git@github.com:plate-platform/plate-apis.git
```

### Initialize Submodules (if already cloned)

```bash
git submodule update --init --recursive
```

### Update All Submodules

```bash
git submodule update --remote --merge
```

## 🏗️ Repository Structure

```
plate-apis/
├── README.md
├── .gitmodules
├── assure/          → git@github.com:plate-platform/assure-api.git
├── flows/           → git@github.com:plate-platform/flows-api.git
├── origin/          → git@github.com:plate-platform/origin-api.git
├── plate-auth/      → git@github.com:plate-platform/plate-auth-common.git
└── workloads/       → git@github.com:plate-platform/workloads-api.git
```

## 🔧 Development Workflow

### Working on a Specific Service

1. Navigate to the service directory:
   ```bash
   cd assure
   ```

2. Make your changes and commit:
   ```bash
   git add .
   git commit -m "feat: add new feature"
   git push origin main
   ```

3. Update the parent repo to track the new commit:
   ```bash
   cd ..
   git add assure
   git commit -m "Update assure submodule"
   git push
   ```

### Pulling Latest Changes

```bash
# Pull parent repo and update submodules
git pull
git submodule update --remote --merge
```

## 🐳 Running Services

Each service can be run individually using Docker:

```bash
cd assure
docker build -t plate-assure-api .
docker run -p 8080:8080 plate-assure-api
```

Or use the config.yaml in each service for local development.

## 📊 Service Ports (Default)

| Service | Default Port |
|---------|--------------|
| assure | 8083 |
| flows | 8084 |
| origin | 8081 |
| workloads | 8082 |
