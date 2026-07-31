variable "compartment_id" {
  description = "OCID do compartment onde o banco de dados sera criado"
  type        = string
}

variable "environment" {
  description = "Nome do ambiente (dev, hml, prod)"
  type        = string
}

variable "db_name" {
  description = "Nome do Autonomous Database (somente letras e numeros, max 14 chars)"
  type        = string
}

variable "admin_password" {
  description = "Senha do usuario ADMIN do Autonomous Database"
  type        = string
  sensitive   = true
}

variable "cpu_core_count" {
  description = "Quantidade de OCPUs do Autonomous Database"
  type        = number
  default     = 1
}

variable "data_storage_size_in_tbs" {
  description = "Tamanho do storage em TB"
  type        = number
  default     = 1
}

variable "db_workload" {
  description = "Tipo de workload (OLTP, DW, AJD, APEX)"
  type        = string
  default     = "OLTP"
}

variable "is_free_tier" {
  description = "Se o Autonomous Database deve usar o always-free tier"
  type        = bool
  default     = false
}

variable "is_auto_scaling_enabled" {
  description = "Habilita auto scaling de CPU"
  type        = bool
  default     = true
}

variable "subnet_id" {
  description = "OCID da subnet para acesso privado ao banco (deixe null para endpoint publico)"
  type        = string
  default     = null
}

variable "whitelisted_ips" {
  description = "Lista de CIDRs autorizados a acessar o banco quando o endpoint for publico"
  type        = list(string)
  default     = []
}

variable "freeform_tags" {
  description = "Tags freeform aplicadas aos recursos"
  type        = map(string)
  default     = {}
}
