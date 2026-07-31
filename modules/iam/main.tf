resource "oci_identity_compartment" "this" {
  compartment_id = var.tenancy_ocid
  name           = "compartment-${var.environment}"
  description    = var.compartment_description
  enable_delete  = true
  freeform_tags  = var.freeform_tags
}

# Policies do OCI so podem ser concedidas a grupos (nunca a um usuario
# individual), por isso o usuario/service account da esteira de CI/CD e
# adicionado a um grupo dedicado, que recebe as permissoes sobre o compartment.
resource "oci_identity_group" "ci_cd" {
  compartment_id = var.tenancy_ocid
  name           = "grp-cicd-${var.environment}"
  description    = "Grupo usado pela esteira de CI/CD para gerenciar recursos do ambiente ${var.environment}"
  freeform_tags  = var.freeform_tags
}

resource "oci_identity_user_group_membership" "ci_cd" {
  group_id = oci_identity_group.ci_cd.id
  user_id  = var.ci_user_ocid
}

resource "oci_identity_policy" "ci_cd" {
  compartment_id = var.tenancy_ocid
  name           = "policy-cicd-${var.environment}"
  description    = "Permissoes da esteira de CI/CD sobre o compartment do ambiente ${var.environment}"

  statements = [
    "Allow group ${oci_identity_group.ci_cd.name} to manage all-resources in compartment id ${oci_identity_compartment.this.id}",
  ]

  freeform_tags = var.freeform_tags
}

resource "oci_identity_group" "admins" {
  count = var.admin_group_name != null ? 1 : 0

  compartment_id = var.tenancy_ocid
  name           = var.admin_group_name
  description    = "Administradores do ambiente ${var.environment}"
  freeform_tags  = var.freeform_tags
}

resource "oci_identity_policy" "admins" {
  count = var.admin_group_name != null ? 1 : 0

  compartment_id = var.tenancy_ocid
  name           = "policy-admins-${var.environment}"
  description    = "Permissoes administrativas sobre o compartment do ambiente ${var.environment}"

  statements = [
    "Allow group ${var.admin_group_name} to manage all-resources in compartment id ${oci_identity_compartment.this.id}",
  ]

  freeform_tags = var.freeform_tags
}
