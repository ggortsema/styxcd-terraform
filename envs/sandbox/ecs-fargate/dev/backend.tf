terraform {
  backend "s3" {
    bucket       = "styxcd-terraform-state-359546647832"
    key          = "ecs-fargate/dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
