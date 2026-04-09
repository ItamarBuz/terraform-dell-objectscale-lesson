# terraform.tfvars

# ObjectScale connection details
objectscale_endpoint = "https://192.168.1.31:4443"
objectscale_username = "root"
objectscale_password = "aabb2323"
objectscale_insecure = true

# List of VDCs to manage
vdc_names = ["vdc1"]

# Teams to onboard, each with an AD admin user
platform_teams = {
  "openshift-infra" = {
    ad_admin_user = "admin_os@demo.local"
    buckets = [
      {
        name  = "logs"
        quota = 500 # GB
      },
      {
        name  = "metrics"
        quota = 200
      }
    ]
  }

  "k8s-dev-core" = {
    ad_admin_user = "k8s_lead@demo.local"
    buckets = [
      {
        name  = "artifacts"
        quota = 300
      }
    ]
  }

  "data-science-team" = {
    ad_admin_user = "ds_manager@demo.local"
    buckets = [
      {
        name  = "datasets"
        quota = 1000
      },
      {
        name  = "models"
        quota = 500
      }
    ]
  }
}

# Default vpool ID (this should be provided by your ObjectScale admin)
default_vpool_id = "default-vpool-id"