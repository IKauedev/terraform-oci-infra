output "cluster_id" {
  description = "OCID do cluster OKE criado"
  value       = oci_containerengine_cluster.this.id
}

output "node_pool_id" {
  description = "OCID do node pool criado"
  value       = oci_containerengine_node_pool.this.id
}
