variable "compartment_id" {
  description = "OCID do compartment onde os recursos de rede serao criados"
  type        = string
}

variable "environment" {
  description = "Nome do ambiente (dev, hml, prod)"
  type        = string
}

variable "vcn_cidr" {
  description = "Bloco CIDR da VCN"
  type        = string
}

variable "public_subnet_cidr" {
  description = "Bloco CIDR da subnet publica"
  type        = string
}

variable "private_subnet_cidr" {
  description = "Bloco CIDR da subnet privada"
  type        = string
}

variable "dns_label" {
  description = "DNS label da VCN (somente letras minusculas e numeros, max 15 chars)"
  type        = string
}

variable "freeform_tags" {
  description = "Tags freeform aplicadas aos recursos"
  type        = map(string)
  default     = {}
}
