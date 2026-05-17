output "ecs_cluster_name" {
  description = "ECS cluster name for StyxCD deployment stages."
  value       = aws_ecs_cluster.this.name
}

output "ecs_cluster_arn" {
  description = "ECS cluster ARN."
  value       = aws_ecs_cluster.this.arn
}

output "ecs_task_execution_role_arn" {
  description = "Task execution role ARN for ECS task definitions."
  value       = aws_iam_role.ecs_task_execution.arn
}

output "ecs_service_security_group_id" {
  description = "Security group ID for ECS Fargate services."
  value       = aws_security_group.fargate_service.id
}

output "alb_security_group_id" {
  description = "ALB security group ID."
  value       = aws_security_group.alb.id
}

output "alb_dns_name" {
  description = "Public ALB DNS name."
  value       = aws_lb.this.dns_name
}

output "alb_listener_arn" {
  description = "HTTP listener ARN."
  value       = aws_lb_listener.http.arn
}

output "frontend_target_group_arn" {
  description = "Frontend target group ARN for ECS service deployment."
  value       = aws_lb_target_group.frontend.arn
}

output "backend_target_group_arn" {
  description = "Backend/API target group ARN for ECS service deployment."
  value       = aws_lb_target_group.backend.arn
}

output "cloudwatch_log_group_name" {
  description = "CloudWatch log group for ECS workloads."
  value       = aws_cloudwatch_log_group.ecs.name
}

output "ecr_repository_urls" {
  description = "Map of ECR repository names to repository URLs."
  value       = { for name, repo in aws_ecr_repository.application : name => repo.repository_url }
}

output "frontend_domain_name" {
  description = "Frontend DNS name."
  value       = aws_route53_record.frontend.fqdn
}

output "backend_domain_name" {
  description = "Backend/API DNS name."
  value       = aws_route53_record.backend.fqdn
}
