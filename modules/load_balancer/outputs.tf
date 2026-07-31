output "load_balancer_id" {
  description = "OCID do load balancer criado"
  value       = oci_load_balancer_load_balancer.this.id
}

output "ip_addresses" {
  description = "Enderecos IP do load balancer"
  value       = oci_load_balancer_load_balancer.this.ip_address_details[*].ip_address
}
