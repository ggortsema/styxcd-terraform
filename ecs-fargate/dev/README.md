# StyxCD ECS/Fargate Platform Terraform

This plan provisions the reusable ECS/Fargate platform used by StyxCD deployment stages.

It intentionally does **not** deploy application task definitions or ECS services. Those belong to StyxCD/Jenkins release stages.

## Owns

- ECS cluster
- ECS task execution role
- ECS service security group
- ALB and ALB security group
- frontend/backend target groups
- listener and backend host routing rule
- Route53 frontend/backend aliases
- CloudWatch log group
- ECR repositories

## Does not own

- application task definitions
- ECS services
- image tags/releases
- app runtime environment values
- rollout/smoke-test lifecycle

## First run

```bash
terraform init
terraform plan
terraform apply
```

## Remote state

Remote state is stored in S3:

```hcl
bucket       = "styxcd-terraform-state-359546647832"
key          = "ecs-fargate/dev/terraform.tfstate"
region       = "us-east-1"
encrypt      = true
use_lockfile = true
```
