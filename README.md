# Ultimate DevOps CI/CD Pipeline on AWS

![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazon-aws&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Jenkins](https://img.shields.io/badge/Jenkins-D24939?style=for-the-badge&logo=jenkins&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)
![ArgoCD](https://img.shields.io/badge/ArgoCD-EF7B4D?style=for-the-badge&logo=argo&logoColor=white)
![SonarQube](https://img.shields.io/badge/SonarQube-4E9BCD?style=for-the-badge&logo=sonarqube&logoColor=white)
![Prometheus](https://img.shields.io/badge/Prometheus-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-F46800?style=for-the-badge&logo=grafana&logoColor=white)

**🔗 Repo:** [github.com/your-username/terraform-jenkins-argocd-eks](#) &nbsp;|&nbsp; **💼 LinkedIn:** [your-profile](#) &nbsp;|&nbsp; **🌐 Live Demo:** _add URL if the app is publicly reachable_

> Replace the placeholder links above with your actual repo, LinkedIn, and (if available) a live demo URL — this is the first thing recruiters click.

## Project Overview

This project demonstrates an end-to-end DevOps implementation on AWS using Infrastructure as Code (Terraform), Continuous Integration (Jenkins), Continuous Deployment (ArgoCD), containerization (Docker), Kubernetes (Amazon EKS), and monitoring (Prometheus & Grafana).

The goal was to automate infrastructure provisioning, application deployment, and delivery while following GitOps principles.

## Architecture

![Architecture Diagram](assets/architecture-diagram.svg)

<details>
<summary>Text version of the flow</summary>

```
                    Developer
                        │
                 Push Code to GitHub
                        │
                Jenkins Pipeline (CI)
                        │
         ┌──────────────┼──────────────┐
         │              │              │
      Maven Build   Unit Tests   SonarQube Scan
         │
      Docker Build
         │
   Push Image to Amazon ECR
         │
 Update Kubernetes Manifests
         │
      GitHub Manifests Repo
         │
        ArgoCD (GitOps)
         │
      Amazon EKS Cluster
         │
 Kubernetes Deployment & Service
         │
 Prometheus + Grafana Monitoring
```

</details>

## Screenshots

> Recruiters and reviewers respond well to visual proof — add your own screenshots here before publishing. Save each image into the `assets/` folder and keep these filenames (or update the paths below to match yours).

| | |
|---|---|
| **Jenkins Pipeline (CI stages passing)** | `![Jenkins Pipeline](assets/jenkins-pipeline.png)` |
| **SonarQube Quality Gate** | `![SonarQube](assets/sonarqube-report.png)` |
| **ArgoCD Application — Synced & Healthy** | `![ArgoCD](assets/argocd-dashboard.png)` |
| **Amazon EKS Cluster / Pods Running** | `![EKS Pods](assets/eks-pods.png)` |
| **Grafana Monitoring Dashboard** | `![Grafana](assets/grafana-dashboard.png)` |

Once you drop the real screenshots into `assets/`, replace the backtick-wrapped markdown in the table (or just paste the `![...](...)` lines directly into the README) so they render as actual images instead of code.

## Technologies Used

| Category | Technology |
|---|---|
| Cloud | AWS |
| Infrastructure as Code | Terraform |
| Version Control | Git & GitHub |
| CI | Jenkins |
| Build Tool | Maven |
| Code Quality | SonarQube |
| Containerization | Docker |
| Container Registry | Amazon ECR |
| Container Orchestration | Amazon EKS |
| Package Manager | Helm |
| GitOps | ArgoCD |
| Monitoring | Prometheus & Grafana |

## Project Structure

```
terraform-jenkins-argocd-eks/
├── Terraform/
│   ├── environments/
│   └── modules/
│       ├── vpc
│       ├── ec2
│       ├── eks
│       ├── ecr
│       ├── iam
│       └── security-groups
│
├── spring-boot-app/
│   ├── src/
│   ├── Dockerfile
│   ├── pom.xml
│   └── JenkinsFile
│
├── helm/
│
├── argocd/
│
└── README.md
```

## Infrastructure Provisioning

Terraform was used to provision AWS infrastructure including:

- VPC
- Public & Private Subnets
- Internet Gateway
- NAT Gateway
- Route Tables
- Security Groups
- IAM Roles
- Jenkins EC2
- SonarQube EC2
- Amazon ECR
- Amazon EKS
- Worker Nodes

## CI Pipeline

The Jenkins pipeline performs the following stages:

```
Git Checkout
      │
Compile
      │
Unit Testing
      │
SonarQube Analysis
      │
Package Application
      │
Docker Build
      │
Push Docker Image to Amazon ECR
```

## CD Pipeline

The deployment pipeline follows GitOps principles.

```
GitHub
    │
ArgoCD
    │
Amazon EKS
    │
Kubernetes Deployment
```

## Monitoring

The Kubernetes cluster is monitored using:

- Prometheus
- Grafana

**Metrics collected include:**
- CPU Utilisation
- Memory Usage
- Pod Health
- Cluster Metrics

## Challenges & Troubleshooting

<details>
<summary><strong>Click to expand — 14 real issues hit and resolved during this build</strong></summary>

### 1. Terraform

**Issue:** Terraform module paths were incorrect after reorganising the project.

**Root Cause:** Modules referenced incorrect relative paths.

**Resolution:** Updated all module source paths and verified using:

```bash
terraform init
terraform validate
terraform plan
```

### 2. Remote State

**Issue:** Terraform state was stored locally.

**Resolution:** Configured:
- Amazon S3 Backend
- DynamoDB State Locking

### 3. Jenkins Installation

**Issue:** Jenkins service failed to start.

**Troubleshooting:**
```bash
systemctl status jenkins
journalctl -u jenkins
```

**Resolution:** Updated EC2 user-data to install:
- Java
- Jenkins
- Git
- Docker

### 4. Docker Permission Issue

**Issue:** Docker commands failed inside Jenkins.

**Error:**
```
permission denied while connecting to Docker daemon
```

**Resolution:** Mounted Docker socket inside Jenkins Docker agent.

```bash
-v /var/run/docker.sock:/var/run/docker.sock
```

### 5. Jenkins Credentials

**Issue:** Pipeline failed to authenticate with AWS.

**Resolution:** Configured Jenkins Credentials for:
- AWS Access Key
- AWS Secret Key
- SonarQube Token

### 6. SonarQube Installation

**Issue:** SonarQube service failed during startup.

**Root Cause:**
- Incorrect Java version
- PostgreSQL configuration
- Linux kernel parameters

**Resolution:** Installed:
- Java 21
- PostgreSQL

Updated:
- `vm.max_map_count`
- `fs.file-max`

### 7. SonarQube Scan

**Issue:** Jenkins could not connect to SonarQube.

**Resolution:** Verified:
- SonarQube URL
- Security Groups
- Authentication Token

### 8. Docker Image Push

**Issue:** Docker images failed to push to Amazon ECR.

**Resolution:** Verified:
- AWS Credentials
- Repository Name
- AWS Region

Performed:
```bash
aws ecr get-login-password
```

### 9. Amazon EKS

**Issue:** EKS cluster creation failed.

**Root Cause:**
- IAM Roles
- Subnet Configuration
- Security Groups

**Resolution:** Updated IAM policies and subnet configuration before recreating the cluster.

### 10. Kubernetes

**Issue:** Pods entered `ImagePullBackOff` state.

**Troubleshooting:**
```bash
kubectl get pods
kubectl describe pod <pod>
kubectl logs <pod>
```

**Resolution:** Attached `AmazonEC2ContainerRegistryReadOnly` policy to the worker node IAM role.

### 11. ArgoCD

**Issue:** Application status remained `OutOfSync`.

**Resolution:** Verified:
- Git Repository URL
- Repository Path
- Target Revision
- Kubernetes Namespace

Performed a manual sync and confirmed the application reached the `Healthy` state.

### 12. Port Forwarding

**Issue:** Application was inaccessible after deployment.

**Troubleshooting:**
```bash
kubectl get svc
kubectl get endpoints
kubectl get pods
```

**Resolution:** Verified:
- Service Type
- Target Port
- NodePort
- Container Port

### 13. Monitoring

**Issue:** Prometheus and Grafana services were not accessible.

**Resolution:** Verified:
```bash
kubectl get svc -n monitoring
kubectl get pods -n monitoring
```

Checked Helm releases and corrected service exposure.

### 14. ECR Image Management

**Issue:** Old Docker images accumulated in Amazon ECR.

**Root Cause:** Amazon ECR retains images by default.

**Resolution:** Configured an Amazon ECR Lifecycle Policy to:
- Automatically remove untagged images
- Retain only the most recent tagged images

</details>

## Lessons Learned

This project provided practical experience with:

- Designing modular Terraform infrastructure
- Managing AWS networking and IAM
- Automating infrastructure provisioning
- Building production-style Jenkins pipelines
- Integrating SonarQube for code quality
- Containerising applications with Docker
- Managing images in Amazon ECR
- Deploying applications to Amazon EKS
- Implementing GitOps using ArgoCD
- Monitoring Kubernetes workloads with Prometheus and Grafana
- Troubleshooting infrastructure, networking, CI/CD, and Kubernetes deployment issues

## Future Improvements

- Implement Blue/Green or Canary deployments
- Integrate OWASP Dependency-Check
- Add Trivy image scanning
- Configure Amazon ECR Lifecycle Policies through Terraform
- Deploy using AWS Load Balancer Controller and Ingress
- Add Horizontal Pod Autoscaler (HPA)
- Enable Cluster Autoscaler
- Integrate Slack or Microsoft Teams notifications into Jenkins
- Add automated backup and disaster recovery strategies
- Introduce multi-environment deployments (Dev, QA, Production)