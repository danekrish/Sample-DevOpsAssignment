# NovintiX DevOps Assignment

This repository contains a sample Node.js REST API, containerization with Docker, CI/CD using AWS CodePipeline + CodeBuild, infrastructure as code with Terraform for AWS EKS/ECR/VPC/IAM, Kubernetes deployment via Helm, monitoring, and image security scanning.

## Quick start

- `npm install` and `npm test` inside `app/`.
- `docker build -t novintix-devops-assignment -f docker/Dockerfile .`
- `terraform init && terraform apply` inside `iac/` to create VPC, ECR, and EKS.
- Configure CodePipeline and CodeBuild with `ci/buildspec.yml` and `ci/deploy-buildspec.yml`.
- Deploy using Helm chart in `k8s/helm-chart/`.
