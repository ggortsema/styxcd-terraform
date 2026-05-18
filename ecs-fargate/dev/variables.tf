variable "aws_region" {
  description = "AWS region where the ECS/Fargate platform will be provisioned."
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name used for tagging and resource naming."
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Platform name used for naming and tagging."
  type        = string
  default     = "styxcd"
}

variable "vpc_id" {
  description = "Existing VPC ID where ECS/Fargate resources will be created."
  type        = string
  default     = "vpc-03c1409b8b6706eaf"
}

variable "subnet_ids" {
  description = "Subnets used by the ALB and ECS Fargate services."
  type        = list(string)

  default = [
    "subnet-0456c940231a01610",
    "subnet-0bcb0dc59bb800e64",
    "subnet-0301cb59ef8ee5186",
    "subnet-06a705ffacbbd0278",
    "subnet-053a2016123480d81",
    "subnet-057ddadb912bf04cd"
  ]
}

variable "route53_zone_name" {
  description = "Public Route53 zone used for platform DNS records."
  type        = string
  default     = "mycroftai.org."
}

variable "frontend_domain_name" {
  description = "DNS name for the frontend application entrypoint."
  type        = string
  default     = "johnny-johnny.mycroftai.org"
}

variable "backend_domain_name" {
  description = "DNS name for the backend/API application entrypoint."
  type        = string
  default     = "api.johnny-johnny.mycroftai.org"
}

variable "frontend_container_port" {
  description = "Container port expected for frontend ECS services deployed onto this platform."
  type        = number
  default     = 3000
}

variable "backend_container_port" {
  description = "Container port expected for backend/API ECS services deployed onto this platform."
  type        = number
  default     = 8080
}

variable "frontend_health_check_path" {
  description = "Health check path for the frontend target group."
  type        = string
  default     = "/"
}

variable "backend_health_check_path" {
  description = "Health check path for the backend/API target group."
  type        = string
  default     = "/"
}

variable "log_retention_in_days" {
  description = "CloudWatch log retention period for ECS platform logs."
  type        = number
  default     = 7
}

variable "task_execution_secret_arns" {
  description = "Optional Secrets Manager ARNs ECS task execution may read. Keep empty unless the platform should grant shared execution-time secret access."
  type        = list(string)
  default     = []
}

variable "alb_allowed_cidr_blocks" {
  description = "CIDR blocks allowed to reach the public ALB over HTTP."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "backend_listener_priority" {
  description = "ALB listener rule priority for backend/API host routing."
  type        = number
  default     = 100
}