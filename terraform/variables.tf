variable "docker_host" {
  description = "Docker daemon endpoint (defaults to null for automatic OS detection)"
  type        = string
  default     = null
}

variable "gemini_api_key" {
  description = "Google Gemini AI API Key"
  type        = string
  default     = ""
  sensitive   = true
}

variable "frontend_port" {
  description = "Host port for PrepHub Frontend"
  type        = number
  default     = 8081
}

variable "backend_port" {
  description = "Host port for PrepHub Backend API"
  type        = number
  default     = 3000
}

variable "pdf_service_port" {
  description = "Host port for PrepHub PDF Maven Service"
  type        = number
  default     = 8082
}

variable "mongodb_port" {
  description = "Host port for MongoDB"
  type        = number
  default     = 27017
}

variable "nagios_port" {
  description = "Host port for Nagios Monitoring Web Dashboard"
  type        = number
  default     = 8085
}

variable "nagios_admin_password" {
  description = "Web interface password for nagiosadmin user"
  type        = string
  default     = "nagiosadmin"
}
