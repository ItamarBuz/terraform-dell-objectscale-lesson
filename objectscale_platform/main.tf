# 1. Look up each VDC by name
data "objectscale_vdc" "vdcs" {
  for_each = toset(var.vdc_names)
  name     = each.value
}

# 2. Look up the storage pool for each VDC
data "objectscale_storage_pool" "sps" {
  for_each = toset(var.vdc_names)

  name   = var.storage_pool_name
  vdc_id = data.objectscale_vdc.vdcs[each.value].vdcs[0].id
}

# 3. Build the zone_mappings list from the looked-up data
locals {
  zone_mappings = [
    for vdc_name in var.vdc_names : {
      vdc          = data.objectscale_vdc.vdcs[vdc_name].vdcs[0].id
      storage_pool = data.objectscale_storage_pool.sps[vdc_name].storage_pools[0].id
    }
  ]
}

# 4. Create the Replication Group
resource "objectscale_replication_group" "geo_rg" {
  name        = "corporate-geo-replication"
  description = "Replication group spanning 3 sites for high availability"

  zone_mappings        = local.zone_mappings
  allow_all_namespaces = true
  enable_rebalancing   = true
}

output "replication_group_id" {
  value = objectscale_replication_group.geo_rg.id
}

output "storage_pool_ids" {
  value = [
    for vdc_name in var.vdc_names :
    data.objectscale_storage_pool.sps[vdc_name].storage_pools[0].id
  ]
}