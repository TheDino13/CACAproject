variable "render_api_key" {
  description = "Render API key. Supply via TF_VAR_render_api_key; never commit it."
  type        = string
  sensitive   = true
}

variable "render_owner_id" {
  description = "Render user or team ID, such as usr-... or tea-..."
  type        = string
  sensitive   = true
}

variable "name_prefix" {
  description = "Unique prefix used for Render resource names."
  type        = string
  default     = "cookie-recipes-lab"
}

variable "region" {
  description = "Render region used for the database and web service."
  type        = string
  default     = "frankfurt"
}

variable "db_plan" {
  description = "Render PostgreSQL plan; review pricing and availability before apply."
  type        = string
  default     = "free"
}

variable "web_plan" {
  description = "Render web service plan; review current pricing before apply."
  type        = string
  default     = "free"
}

variable "image_url" {
  description = "GHCR image repository to deploy."
  type        = string
  default     = "ghcr.io/thedino13/cacaproject"
}

variable "image_tag" {
  description = "GHCR image tag. Prefer a commit SHA for reproducible updates."
  type        = string
  default     = "latest"
}

variable "flask_secret_key" {
  description = "Secret used by Flask sessions."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.flask_secret_key) >= 32
    error_message = "flask_secret_key must contain at least 32 characters."
  }
}

variable "app_env" {
  description = "Application marker used to demonstrate an in-place Terraform update."
  type        = string
  default     = "lab-v1"
}
