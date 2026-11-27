terraform {
  required_version = ">= 1.0.0"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {
  host = var.docker_host
}

# -----------------------------------------------------------------------------
# Networks and Persistent Volumes
# -----------------------------------------------------------------------------

resource "docker_network" "prephub_network" {
  name   = "prephub-network"
  driver = "bridge"
}

resource "docker_volume" "mongo_data" {
  name = "prephub-mongo-data"
}

# -----------------------------------------------------------------------------
# Docker Images
# -----------------------------------------------------------------------------

resource "docker_image" "mongo" {
  name         = "mongo:latest"
  keep_locally = true
}

resource "docker_image" "backend" {
  name         = "prephub-backend:latest"
  keep_locally = true
}

resource "docker_image" "frontend" {
  name         = "prephub-frontend:latest"
  keep_locally = true
}

resource "docker_image" "pdf_service" {
  name         = "prephub-pdf-service:latest"
  keep_locally = true
}

resource "docker_image" "nagios" {
  name         = "prephub-nagios:latest"
  keep_locally = true
}

# -----------------------------------------------------------------------------
# Containers
# -----------------------------------------------------------------------------

# 1. MongoDB Database Container
resource "docker_container" "db" {
  name    = "prephub-mongodb"
  image   = docker_image.mongo.image_id
  restart = "always"

  networks_advanced {
    name    = docker_network.prephub_network.name
    aliases = ["db", "prephub-mongodb"]
  }

  volumes {
    volume_name    = docker_volume.mongo_data.name
    container_path = "/data/db"
  }

  ports {
    internal = 27017
    external = var.mongodb_port
  }
}

# 2. Node.js / Express Backend Container
resource "docker_container" "backend" {
  name    = "prephub-backend"
  image   = docker_image.backend.image_id
  restart = "always"

  networks_advanced {
    name    = docker_network.prephub_network.name
    aliases = ["backend", "prephub-backend"]
  }

  ports {
    internal = 3000
    external = var.backend_port
  }

  env = [
    "PORT=3000",
    "MONGO_URI=mongodb://db:27017/prephub",
    "GEMINI_API_KEY=${var.gemini_api_key}"
  ]

  depends_on = [
    docker_container.db
  ]
}

# 3. React Frontend Nginx Container
resource "docker_container" "frontend" {
  name    = "prephub-frontend"
  image   = docker_image.frontend.image_id
  restart = "always"

  networks_advanced {
    name    = docker_network.prephub_network.name
    aliases = ["frontend", "prephub-frontend"]
  }

  ports {
    internal = 80
    external = var.frontend_port
  }

  depends_on = [
    docker_container.backend
  ]
}

# 4. Java 11 Maven PDF Microservice Container
resource "docker_container" "pdf_service" {
  name    = "prephub-pdf-service"
  image   = docker_image.pdf_service.image_id
  restart = "always"

  networks_advanced {
    name    = docker_network.prephub_network.name
    aliases = ["pdf-maven-service", "prephub-pdf-service"]
  }

  ports {
    internal = 8080
    external = var.pdf_service_port
  }
}

# 5. Nagios Core Observability Container
resource "docker_container" "nagios" {
  name    = "prephub-nagios"
  image   = docker_image.nagios.image_id
  restart = "always"

  networks_advanced {
    name    = docker_network.prephub_network.name
    aliases = ["nagios", "prephub-nagios"]
  }

  ports {
    internal = 80
    external = var.nagios_port
  }

  env = [
    "NAGIOSADMIN_USER=nagiosadmin",
    "NAGIOSADMIN_PASS=${var.nagios_admin_password}"
  ]

  depends_on = [
    docker_container.db,
    docker_container.backend,
    docker_container.frontend,
    docker_container.pdf_service
  ]
}
