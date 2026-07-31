# ---------------------------------------------------------------------------
# Autenticacao do provider OCI (preenchidas via TF_VAR_* nos GitHub Secrets)
# ---------------------------------------------------------------------------

variable "tenancy_ocid" {
  description = "OCID da tenancy OCI"
  type        = string
}

variable "user_ocid" {
  description = "OCID do usuario/service account usado para autenticacao"
  type        = string
}

variable "fingerprint" {
  description = "Fingerprint da chave API usada para autenticacao"
  type        = string
}

variable "private_key" {
  description = "Conteudo da chave privada API (PEM) usada para autenticacao"
  type        = string
  sensitive   = true
}

variable "region" {
  description = "Regiao OCI onde os recursos serao provisionados"
  type        = string
  default     = "sa-saopaulo-1"
}

variable "ci_user_ocid" {
  description = "OCID do usuario/service account usado pela esteira de CI/CD"
  type        = string
}

# ---------------------------------------------------------------------------
# Rede
# ---------------------------------------------------------------------------

variable "vcn_cidr" {
  description = "Bloco CIDR da VCN do ambiente"
  type        = string
  default     = "10.10.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Bloco CIDR da subnet publica"
  type        = string
  default     = "10.10.0.0/24"
}

variable "private_subnet_cidr" {
  description = "Bloco CIDR da subnet privada"
  type        = string
  default     = "10.10.1.0/24"
}

variable "availability_domain" {
  description = "Availability domain utilizado pelos recursos zonais"
  type        = string
}

# ---------------------------------------------------------------------------
# Compute / OKE
# ---------------------------------------------------------------------------

variable "compute_image_id" {
  description = "OCID da imagem usada pelas instancias de compute"
  type        = string
}

variable "oke_node_image_id" {
  description = "OCID da imagem usada pelos worker nodes do OKE"
  type        = string
}

variable "ssh_public_key" {
  description = "Chave publica SSH injetada nas instancias e worker nodes"
  type        = string
}

variable "oke_kubernetes_version" {
  description = "Versao do Kubernetes do cluster OKE"
  type        = string
  default     = "v1.29.1"
}

# ---------------------------------------------------------------------------
# Database
# ---------------------------------------------------------------------------

variable "db_admin_password" {
  description = "Senha do usuario ADMIN do Autonomous Database"
  type        = string
  sensitive   = true
}

# ---------------------------------------------------------------------------
# Storage
# ---------------------------------------------------------------------------

variable "storage_bucket_name" {
  description = "Nome base do bucket de Object Storage"
  type        = string
  default     = "app-artifacts"
}
