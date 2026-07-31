variable "compartment_id" {
  description = "OCID do compartment onde os recursos de storage serao criados"
  type        = string
}

variable "environment" {
  description = "Nome do ambiente (dev, hml, prod)"
  type        = string
}

variable "bucket_name" {
  description = "Nome do bucket de Object Storage"
  type        = string
}

variable "bucket_access_type" {
  description = "Tipo de acesso do bucket (NoPublicAccess, ObjectRead, ObjectReadWithoutList)"
  type        = string
  default     = "NoPublicAccess"
}

variable "enable_versioning" {
  description = "Habilita versionamento de objetos no bucket"
  type        = bool
  default     = true
}

variable "create_block_volume" {
  description = "Se um Block Volume adicional deve ser criado"
  type        = bool
  default     = false
}

variable "availability_domain" {
  description = "Availability domain do Block Volume (obrigatorio se create_block_volume = true)"
  type        = string
  default     = null
}

variable "block_volume_size_in_gbs" {
  description = "Tamanho do Block Volume em GB"
  type        = number
  default     = 50
}

variable "freeform_tags" {
  description = "Tags freeform aplicadas aos recursos"
  type        = map(string)
  default     = {}
}
