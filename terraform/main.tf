terraform {
  required_version = ">= 1.5.0"

  required_providers {
    render = {
      source  = "render-oss/render"
      version = "~> 1.0"
    }
  }
}

provider "render" {
  api_key  = var.render_api_key
  owner_id = var.render_owner_id
}

resource "render_postgres" "db" {
  name          = "${var.name_prefix}-db"
  plan          = var.db_plan
  region        = var.region
  version       = "16"
  database_name = "pizzeriadb"
  database_user = "pizzeria"
}

resource "render_web_service" "app" {
  name              = "${var.name_prefix}-web"
  plan              = var.web_plan
  region            = var.region
  health_check_path = "/"
  num_instances     = 1

  runtime_source = {
    image = {
      image_url = var.image_url
      tag       = var.image_tag
    }
  }

  env_vars = {
    DATABASE_URL = {
      value = render_postgres.db.connection_info.internal_connection_string
    }
    FLASK_SECRET_KEY = {
      value = var.flask_secret_key
    }
    APP_ENV = {
      value = var.app_env
    }
    PORT = {
      value = "10000"
    }
  }
}

output "app_url" {
  description = "Public URL for the PizzaWSB web service."
  value       = render_web_service.app.url
}
