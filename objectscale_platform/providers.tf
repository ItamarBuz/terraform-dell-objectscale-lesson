terraform {
  required_providers {
    objectscale = {
      source  = "dell/objectscale"
      version = "~> 1.0.0" # Use the latest stable version
    }
  }
}

provider "objectscale" {
  # These should be set via environment variables (OS_ENDPOINT, OS_USERNAME, etc.)
  # for security best practices.
  endpoint = var.objectscale_endpoint
  username = var.objectscale_username
  password = var.objectscale_password
  insecure = var.objectscale_insecure
}
