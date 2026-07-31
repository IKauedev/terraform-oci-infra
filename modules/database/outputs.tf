output "database_id" {
  description = "OCID do Autonomous Database criado"
  value       = oci_database_autonomous_database.this.id
}

output "connection_urls" {
  description = "URLs de conexao do Autonomous Database"
  value       = oci_database_autonomous_database.this.connection_urls
}
