output "compartment_id" {
  description = "OCID do compartment do ambiente dev"
  value       = module.iam.compartment_id
}

output "vcn_id" {
  description = "OCID da VCN do ambiente dev"
  value       = module.network.vcn_id
}

output "oke_cluster_id" {
  description = "OCID do cluster OKE do ambiente dev"
  value       = module.oke.cluster_id
}

output "database_id" {
  description = "OCID do Autonomous Database do ambiente dev"
  value       = module.database.database_id
}

output "load_balancer_ip_addresses" {
  description = "Enderecos IP do load balancer do ambiente dev"
  value       = module.load_balancer.ip_addresses
}

output "storage_bucket_name" {
  description = "Nome do bucket de Object Storage do ambiente dev"
  value       = module.storage.bucket_name
}
