# variables.tf

# ObjectScale connection details
variable "objectscale_endpoint" {
  type        = string
  description = "The endpoint for connecting to the ObjectScale service."
}

variable "objectscale_username" {
  type        = string
  description = "The username to authenticate with ObjectScale."
}

variable "objectscale_password" {
  type        = string
  description = "The password to authenticate with ObjectScale."
}

variable "objectscale_insecure" {
  type        = string
  description = "Whether to allow insecure connections to the ObjectScale service."
}

# Virtual Data Centers
variable "vdc_names" {
  description = "List of VDCs to manage"
  type        = list(string)
  default     = ["vdc1"]
}

# Storage Pool Name
variable "storage_pool_name" {
  type    = string
  default = "rg1"
}

# Teams configuration
variable "platform_teams" {
  description = "Map of teams to onboard. Key is team name, value is AD group/admin."
  type = map(object({
    ad_admin_user = string # AD admin user (e.g. "jdoe@corp.local")
  }))
}

# Default Virtual Pool ID (You will need to provide this in the `tfvars`)
variable "default_vpool_id" {
  description = "The default vpool ID to be used for namespaces."
  type        = string
}