variable "compartment_id" {
  description = "OCID do compartment onde as instancias serao criadas"
  type        = string
}

variable "environment" {
  description = "Nome do ambiente (dev, hml, prod)"
  type        = string
}

variable "availability_domain" {
  description = "Availability domain onde o instance pool sera criado"
  type        = string
}

variable "subnet_id" {
  description = "OCID da subnet onde as instancias serao provisionadas"
  type        = string
}

variable "image_id" {
  description = "OCID da imagem utilizada nas instancias"
  type        = string
}

variable "shape" {
  description = "Shape da instancia (ex: VM.Standard.E4.Flex)"
  type        = string
  default     = "VM.Standard.E4.Flex"
}

variable "ocpus" {
  description = "Quantidade de OCPUs (para shapes flexiveis)"
  type        = number
  default     = 1
}

variable "memory_in_gbs" {
  description = "Quantidade de memoria em GB (para shapes flexiveis)"
  type        = number
  default     = 8
}

variable "ssh_public_key" {
  description = "Chave publica SSH injetada nas instancias"
  type        = string
}

variable "pool_size" {
  description = "Quantidade de instancias no instance pool"
  type        = number
  default     = 1
}

variable "freeform_tags" {
  description = "Tags freeform aplicadas aos recursos"
  type        = map(string)
  default     = {}
}
