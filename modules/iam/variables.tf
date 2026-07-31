variable "tenancy_ocid" {
  description = "OCID da tenancy (compartment raiz)"
  type        = string
}

variable "environment" {
  description = "Nome do ambiente (dev, hml, prod)"
  type        = string
}

variable "compartment_description" {
  description = "Descricao do compartment do ambiente"
  type        = string
  default     = "Compartment gerenciado via Terraform"
}

variable "admin_group_name" {
  description = "Nome do grupo com permissoes administrativas sobre o compartment"
  type        = string
  default     = null
}

variable "ci_user_ocid" {
  description = "OCID do usuario/service account usado pela esteira de CI/CD para aplicar o Terraform"
  type        = string
}

variable "freeform_tags" {
  description = "Tags freeform aplicadas aos recursos"
  type        = map(string)
  default     = {}
}
