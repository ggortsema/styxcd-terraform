variable "aws_region" {
  type        = string
  description = "AWS region for the ECS Fargate platform."
  default     = "us-east-1"
}

variable "aws_account_id" {
  type        = string
  description = "AWS account ID used for ECR image references and ARNs."
  default     = "359546647832"
}

variable "environment_class" {
  type        = string
  description = "Logical environment class from StyxCD, such as sandbox, dev, qa, or prod."
  default     = "sandbox"
}

variable "environment_name" {
  type        = string
  description = "Concrete StyxCD environment instance name."
  default     = "johnny-sandbox"
}

variable "app_set_name" {
  type        = string
  description = "Human-readable name for the application set deployed by this Terraform root."
  default     = "johnny-johnny-platform"
}

variable "vpc_id" {
  type        = string
  description = "VPC where ECS Fargate services and the ALB will be deployed."
  default     = "vpc-03c1409b8b6706eaf"
}

variable "subnet_ids" {
  type        = list(string)
  description = "Subnets where the ALB and ECS Fargate tasks will run."

  default = [
    "subnet-0456c940231a01610",
    "subnet-0bcb0dc59bb800e64",
    "subnet-0301cb59ef8ee5186",
    "subnet-06a705ffacbbd0278",
    "subnet-053a2016123480d81",
    "subnet-057ddadb912bf04cd"
  ]
}

variable "domain_name" {
  type        = string
  description = "Route53 hosted zone domain name."
  default     = "mycroftai.org"
}

variable "ui_host_name" {
  type        = string
  description = "Public host name for the UI."
  default     = "johnny-johnny.mycroftai.org"
}

variable "api_host_name" {
  type        = string
  description = "Public host name for the API."
  default     = "api.johnny-johnny.mycroftai.org"
}

variable "backend_image" {
  type        = string
  description = "Backend container image URI."
  default     = "359546647832.dkr.ecr.us-east-1.amazonaws.com/johnny-johnny/johnny-johnny-backend:latest"
}

variable "ui_image" {
  type        = string
  description = "UI container image URI."
  default     = "359546647832.dkr.ecr.us-east-1.amazonaws.com/johnny-johnny/johnny-johnny-ui:latest"
}

variable "openai_secret_arn" {
  type        = string
  description = "Secrets Manager ARN for OPENAI_API_KEY."
  default     = "arn:aws:secretsmanager:us-east-1:359546647832:secret:OPENAI_API_KEY-tX6Orz"
}
