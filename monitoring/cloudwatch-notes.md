# Monitoring & Logging (CloudWatch)

- Enable EKS control plane logging to CloudWatch.
- Configure application logs by using aws-for-fluent-bit DaemonSet to ship container logs from /var/log/containers to CloudWatch log group `/eks/novintix-devops-app`.
- Create basic CloudWatch dashboard:
  - CPUUtilization and MemoryUtilization for worker node ASG or managed node group.
  - Application 5xx error count from ALB target group metrics.
- Add CloudWatch alarms:
  - High CPU on nodes.
  - High 5xx from ALB.
