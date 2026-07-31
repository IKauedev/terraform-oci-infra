variable "compartment_id" {
  description = "OCID do compartment onde o load balancer sera criado"
  type        = string
}

variable "environment" {
  description = "Nome do ambiente (dev, hml, prod)"
  type        = string
}

variable "subnet_ids" {
  description = "Lista de OCIDs das subnets onde o load balancer sera criado (1 subnet para privado, 2 para publico regional)"
  type        = list(string)
}

variable "is_private" {
  description = "Se o load balancer deve ser privado"
  type        = bool
  default     = false
}

variable "min_bandwidth_mbps" {
  description = "Largura de banda minima (Mbps) do load balancer flexivel"
  type        = number
  default     = 10
}

variable "max_bandwidth_mbps" {
  description = "Largura de banda maxima (Mbps) do load balancer flexivel"
  type        = number
  default     = 100
}

variable "backend_port" {
  description = "Porta usada pelos servidores backend"
  type        = number
  default     = 80
}

variable "backend_set_policy" {
  description = "Politica de balanceamento do backend set"
  type        = string
  default     = "ROUND_ROBIN"
}

variable "health_check_path" {
  description = "Caminho utilizado pelo health check HTTP"
  type        = string
  default     = "/health"
}

variable "listener_port" {
  description = "Porta publica do listener"
  type        = number
  default     = 443
}

variable "backend_ips" {
  description = "Lista de enderecos IP dos servidores backend"
  type        = list(string)
  default     = []
}

variable "freeform_tags" {
  description = "Tags freeform aplicadas aos recursos"
  type        = map(string)
  default     = {}
}
