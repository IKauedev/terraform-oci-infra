# Backend remoto usando o endpoint S3-compatible do OCI Object Storage.
# Os valores reais (bucket, namespace, chaves) NAO sao commitados: sao fornecidos
# em tempo de "terraform init" via -backend-config, tanto localmente (backend.hcl,
# que esta no .gitignore) quanto pela esteira de CI/CD (a partir dos GitHub Secrets).
#
# Uso local:
#   cp backend.hcl.example backend.hcl
#   terraform init -backend-config=backend.hcl
#
# Credenciais de acesso (Customer Secret Key do OCI) sao lidas das variaveis de
# ambiente padrao do provider AWS/S3:
#   AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY
terraform {
  backend "s3" {
    key                         = "terraform-oci-infra/prod/terraform.tfstate"
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_requesting_account_id  = true
    force_path_style            = true
  }
}
