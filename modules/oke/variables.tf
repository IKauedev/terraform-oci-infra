variable "compartment_id" {
  description = "OCID do compartment onde o cluster OKE sera criado"
  type        = string
}

variable "environment" {
  description = "Nome do ambiente (dev, hml, prod)"
  type        = string
}

variable "vcn_id" {
  description = "OCID da VCN onde o cluster sera criado"
  type        = string
}

variable "kubernetes_version" {
  description = "Versao do Kubernetes do cluster OKE"
  type        = string
  default     = "v1.29.1"
}

variable "pods_cidr" {
  description = "CIDR usado pelos pods do cluster"
  type        = string
  default     = "10.244.0.0/16"
}

variable "services_cidr" {
  description = "CIDR usado pelos services do cluster"
  type        = string
  default     = "10.96.0.0/16"
}

variable "node_pool_subnet_id" {
  description = "OCID da subnet onde os worker nodes serao criados"
  type        = string
}

variable "endpoint_subnet_id" {
  description = "OCID da subnet do endpoint da API do Kubernetes"
  type        = string
}

variable "availability_domain" {
  description = "Availability domain dos worker nodes"
  type        = string
}

variable "node_shape" {
  description = "Shape dos worker nodes"
  type        = string
  default     = "VM.Standard.E4.Flex"
}

variable "node_ocpus" {
  description = "OCPUs por worker node (shapes flexiveis)"
  type        = number
  default     = 2
}

variable "node_memory_in_gbs" {
  description = "Memoria por worker node em GB (shapes flexiveis)"
  type        = number
  default     = 16
}

variable "node_pool_size" {
  description = "Quantidade de worker nodes no node pool"
  type        = number
  default     = 3
}

variable "node_image_id" {
  description = "OCID da imagem utilizada pelos worker nodes"
  type        = string
}

variable "ssh_public_key" {
  description = "Chave publica SSH injetada nos worker nodes"
  type        = string
}

variable "freeform_tags" {
  description = "Tags freeform aplicadas aos recursos"
  type        = map(string)
  default     = {}
}
