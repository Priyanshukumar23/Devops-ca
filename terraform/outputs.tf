output "frontend_url" {
  description = "PrepHub Web Application URL"
  value       = "http://localhost:${var.frontend_port}"
}

output "backend_api_url" {
  description = "PrepHub Backend REST API URL"
  value       = "http://localhost:${var.backend_port}"
}

output "pdf_service_url" {
  description = "PDF Maven Microservice URL"
  value       = "http://localhost:${var.pdf_service_port}"
}

output "nagios_dashboard_url" {
  description = "Nagios Core Monitoring Dashboard URL"
  value       = "http://localhost:${var.nagios_port}/nagios"
}

output "nagios_credentials" {
  description = "Default credentials for Nagios Core"
  value       = "Username: nagiosadmin | Password: ${var.nagios_admin_password}"
}
