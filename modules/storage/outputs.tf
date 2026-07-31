output "bucket_name" {
  description = "Nome do bucket de Object Storage criado"
  value       = oci_objectstorage_bucket.this.name
}

output "namespace" {
  description = "Namespace de Object Storage da tenancy"
  value       = data.oci_objectstorage_namespace.this.namespace
}

output "block_volume_id" {
  description = "OCID do Block Volume criado (se aplicavel)"
  value       = var.create_block_volume ? oci_core_volume.this[0].id : null
}
