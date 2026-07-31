output "vcn_id" {
  description = "OCID da VCN criada"
  value       = oci_core_vcn.this.id
}

output "public_subnet_id" {
  description = "OCID da subnet publica"
  value       = oci_core_subnet.public.id
}

output "private_subnet_id" {
  description = "OCID da subnet privada"
  value       = oci_core_subnet.private.id
}

output "public_route_table_id" {
  description = "OCID da route table publica"
  value       = oci_core_route_table.public.id
}

output "private_route_table_id" {
  description = "OCID da route table privada"
  value       = oci_core_route_table.private.id
}

output "public_security_list_id" {
  description = "OCID da security list publica"
  value       = oci_core_security_list.public.id
}

output "private_security_list_id" {
  description = "OCID da security list privada"
  value       = oci_core_security_list.private.id
}
