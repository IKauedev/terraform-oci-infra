resource "oci_database_autonomous_database" "this" {
  compartment_id           = var.compartment_id
  db_name                  = var.db_name
  display_name             = "adb-${var.environment}"
  admin_password           = var.admin_password
  cpu_core_count           = var.cpu_core_count
  data_storage_size_in_tbs = var.data_storage_size_in_tbs
  db_workload              = var.db_workload
  is_free_tier             = var.is_free_tier
  is_auto_scaling_enabled  = var.is_auto_scaling_enabled
  freeform_tags            = var.freeform_tags

  subnet_id           = var.subnet_id
  nsg_ids             = []
  whitelisted_ips     = var.subnet_id == null ? var.whitelisted_ips : null

  lifecycle {
    ignore_changes = [admin_password]
  }
}
