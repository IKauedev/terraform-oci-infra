output "instance_pool_id" {
  description = "OCID do instance pool criado"
  value       = oci_core_instance_pool.this.id
}

output "instance_configuration_id" {
  description = "OCID da instance configuration usada pelo pool"
  value       = oci_core_instance_configuration.this.id
}
