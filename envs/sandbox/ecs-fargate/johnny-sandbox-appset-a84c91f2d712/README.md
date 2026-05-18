# johnny-sandbox / johnny-johnny-platform / ECS Fargate

Terraform root for the StyxCD sandbox ECS Fargate app set containing:

- `johnny-johnny-backend`
- `johnny-johnny-ui`

## StyxCD resolution identity

This root is intended to be resolved from:

```text
environment_name = johnny-sandbox
app_set          = johnny-johnny-backend + johnny-johnny-ui
platform         = ecs-fargate
```

Suggested StyxCD path convention:

```text
envs/<environment-class>/<platform>/<environment-name>-<app-set-name>/
```

This root therefore lives at:

```text
envs/sandbox/ecs-fargate/johnny-sandbox-johnny-johnny-platform/
```

## Remote state

This root uses S3 backend state with native S3 lockfile support:

```hcl
terraform {
  backend "s3" {
    bucket       = "styxcd-terraform-state-359546647832"
    key          = "ecs-fargate/dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
```

## Jenkins usage

```bash
terraform init
terraform validate
terraform plan -out="plans/johnny-sandbox/appset-<hash>.tfplan"
terraform apply "plans/johnny-sandbox/appset-<hash>.tfplan"
```

Do not commit generated `.tfplan` files.
