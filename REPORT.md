# Design Decisions

- Node.js REST API with simple health and sample endpoint to keep application logic minimal.
- Multi-stage Dockerfile using Node.js alpine base image for smaller production image.
- AWS ECR selected as registry to integrate with EKS and CodeBuild.
- Terraform used to define core AWS resources (VPC, ECR, EKS, IAM) as reproducible infrastructure.
- AWS CodePipeline + CodeBuild chosen for CI/CD to stay in AWS ecosystem and integrate with ECR and EKS.
- Trivy integrated in buildspec to fail builds on HIGH/CRITICAL vulnerabilities.
- Helm used for Kubernetes deployment with liveness/readiness probes and rolling update support.
- CloudWatch used for logging and metrics with basic dashboards and alarms.
