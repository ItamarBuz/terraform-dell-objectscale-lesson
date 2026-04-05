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

output "team_namespace_ids" {
  value = { for k, ns in objectscale_namespace.team_ns : k => ns.id }
}

output "team_admin_users" {
  value = { for k, user in objectscale_management_user.team_admins : k => user.name }
}

