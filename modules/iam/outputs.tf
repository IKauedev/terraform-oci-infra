output "compartment_id" {
  description = "OCID do compartment criado para o ambiente"
  value       = oci_identity_compartment.this.id
}

output "ci_cd_group_id" {
  description = "OCID do grupo usado pela esteira de CI/CD"
  value       = oci_identity_group.ci_cd.id
}
