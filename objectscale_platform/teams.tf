locals {
  team_buckets = flatten([
    for team_name, team in var.platform_teams : [
      for bucket in team.buckets : {
        team_name  = team_name
        bucket_name = bucket.name
        quota       = bucket.quota
      }
    ]
  ])
}

resource "objectscale_namespace" "team_ns" {
  for_each = var.platform_teams

  name                        = each.key
  default_data_services_vpool = var.default_vpool_id
}

resource "objectscale_management_user" "team_admins" {
  for_each = var.platform_teams

  name = each.value.ad_admin_user  # already contains full UPN with @
  type = "AD_LDAP_USER"
}

resource "objectscale_bucket" "team_buckets" {
  for_each = {
    for tb in local.team_buckets :
    "${tb.team_name}-${tb.bucket_name}" => tb
  }

  name = each.value.bucket_name

  # REQUIRED by provider
  namespace         = objectscale_namespace.team_ns[each.value.team_name].name
  owner             = objectscale_management_user.team_admins[each.value.team_name].name
  replication_group = objectscale_replication_group.geo_rg.id
}

output "team_namespace_ids" {
  value = { for k, ns in objectscale_namespace.team_ns : k => ns.id }
}

output "team_admin_users" {
  value = { for k, user in objectscale_management_user.team_admins : k => user.name }
}

output "team_buckets" {
  value = {
    for k, b in objectscale_bucket.team_buckets :
    k => {
      name         = b.name
      namespace_id = b.namespace_id
    }
  }
}