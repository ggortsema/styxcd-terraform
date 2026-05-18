output "ecs_cluster_name" {
  value = aws_ecs_cluster.main.name
}

output "alb_dns_name" {
  value = aws_lb.main.dns_name
}

output "ui_url" {
  value = "http://${var.ui_host_name}"
}

output "api_url" {
  value = "http://${var.api_host_name}"
}

output "backend_service_name" {
  value = aws_ecs_service.backend.name
}

output "ui_service_name" {
  value = aws_ecs_service.ui.name
}
