# terraform-oci-infra

Infraestrutura como código para a **Oracle Cloud Infrastructure (OCI)**, organizada em módulos Terraform segmentados por componente (rede, IAM, compute, OKE, banco de dados, storage e load balancer) e separada por ambiente (`dev`, `hml`, `prod`), com esteiras de CI/CD automatizadas via **GitHub Actions**.

[![Deploy - dev](https://github.com/IKauedev/terraform-oci-infra/actions/workflows/dev.yml/badge.svg)](https://github.com/IKauedev/terraform-oci-infra/actions/workflows/dev.yml)
[![Deploy - hml](https://github.com/IKauedev/terraform-oci-infra/actions/workflows/hml.yml/badge.svg)](https://github.com/IKauedev/terraform-oci-infra/actions/workflows/hml.yml)
[![Deploy - prod](https://github.com/IKauedev/terraform-oci-infra/actions/workflows/prod.yml/badge.svg)](https://github.com/IKauedev/terraform-oci-infra/actions/workflows/prod.yml)
[![PR Validation](https://github.com/IKauedev/terraform-oci-infra/actions/workflows/pr-validate.yml/badge.svg)](https://github.com/IKauedev/terraform-oci-infra/actions/workflows/pr-validate.yml)

## Visão geral

Este repositório provisiona, de forma versionada e auditável, a infraestrutura de uma aplicação na OCI:

- **Rede** (VCN, subnets pública/privada, internet gateway, NAT gateway, service gateway, route tables, security lists)
- **IAM** (compartment por ambiente, dynamic group e policies para a esteira de CI/CD, grupo de administradores)
- **Compute** (instance configuration + instance pool)
- **OKE** (cluster Kubernetes gerenciado + node pool)
- **Database** (Autonomous Database)
- **Storage** (bucket de Object Storage + Block Volume opcional)
- **Load Balancer** (flexible load balancer, backend set, listener e health check)

Cada componente é um módulo Terraform independente e reutilizável, consumido por três raízes de execução isoladas (`environments/dev`, `environments/hml`, `environments/prod`), cada uma com seu próprio state remoto.

## Estrutura do repositório

```
terraform-oci-infra/
├── .github/workflows/       # Esteiras de CI/CD (uma por ambiente + validação de PR)
│   ├── terraform.yml        # Workflow reutilizável (init/fmt/validate/plan/apply)
│   ├── pr-validate.yml      # Plan automático nos ambientes afetados por um PR
│   ├── dev.yml               # Deploy automático do ambiente dev
│   ├── hml.yml                # Deploy automático do ambiente hml
│   └── prod.yml               # Deploy do ambiente prod (protegido por aprovação manual)
│
├── environments/             # Uma raiz Terraform (state isolado) por ambiente
│   ├── dev/
│   ├── hml/
│   └── prod/
│       ├── backend.tf              # Backend remoto (OCI Object Storage, S3-compatible)
│       ├── backend.hcl.example     # Exemplo de configuração do backend
│       ├── providers.tf            # Provider OCI
│       ├── variables.tf            # Variáveis de entrada do ambiente
│       ├── main.tf                 # Composição dos módulos para o ambiente
│       ├── outputs.tf              # Saídas relevantes do ambiente
│       └── terraform.tfvars.example
│
└── modules/                  # Componentes segmentados e reutilizáveis
    ├── network/
    ├── iam/
    ├── compute/
    ├── oke/
    ├── database/
    ├── storage/
    └── load_balancer/
```

## Ambientes

| Ambiente | Diretório               | Branch de deploy | Aprovação manual | Dimensionamento                  |
|----------|--------------------------|-------------------|-------------------|-----------------------------------|
| dev      | `environments/dev`       | `main`            | Não                | Menor (1 OCPU, ADB free tier)     |
| hml      | `environments/hml`       | `main`            | Opcional           | Intermediário                     |
| prod     | `environments/prod`      | `main`            | Recomendado        | Maior, com HA (mais réplicas)     |

Os três ambientes compartilham os mesmos módulos em `modules/`, variando apenas o dimensionamento e as variáveis passadas em cada `environments/<env>/main.tf`.

## Esteiras de CI/CD (GitHub Actions)

O CI/CD é segmentado por ambiente, cada um com sua própria esteira, todas construídas sobre um **workflow reutilizável** (`terraform.yml`) que executa `fmt`, `init`, `validate`, `plan` e, opcionalmente, `apply`:

- **`pr-validate.yml`**: em cada Pull Request, detecta quais ambientes foram afetados pelas mudanças (via `dorny/paths-filter`) e roda `terraform plan` apenas para eles — sem aplicar nada.
- **`dev.yml`** / **`hml.yml`** / **`prod.yml`**: ao dar merge na `main`, cada esteira dispara `plan` + `apply` para o seu respectivo ambiente, mas **somente se os arquivos daquele ambiente (ou de `modules/`) foram alterados**.
- O job do ambiente `prod` referencia o [GitHub Environment](https://docs.github.com/actions/deployment/targeting-different-environments/using-environments-for-deployment) `prod`. Configure ali um **required reviewer** em *Settings → Environments → prod* para exigir aprovação manual antes do apply em produção.

### Segredos necessários (por GitHub Environment: `dev`, `hml`, `prod`)

Configure em *Settings → Environments → \<env\> → Secrets*:

| Secret                  | Descrição                                                          |
|--------------------------|---------------------------------------------------------------------|
| `TENANCY_OCID`            | OCID da tenancy OCI                                                 |
| `USER_OCID`               | OCID do usuário/service account usado para autenticação             |
| `FINGERPRINT`             | Fingerprint da chave API                                            |
| `PRIVATE_KEY`             | Conteúdo da chave privada API (PEM)                                  |
| `OCI_REGION`              | Região OCI (ex: `sa-saopaulo-1`)                                     |
| `CI_USER_OCID`            | OCID do usuário/service account usado pela própria esteira          |
| `AVAILABILITY_DOMAIN`     | Availability domain usado pelos recursos zonais                     |
| `COMPUTE_IMAGE_ID`        | OCID da imagem usada pelas instâncias de compute                    |
| `OKE_NODE_IMAGE_ID`       | OCID da imagem usada pelos worker nodes do OKE                      |
| `SSH_PUBLIC_KEY`          | Chave pública SSH injetada nas instâncias e worker nodes             |
| `DB_ADMIN_PASSWORD`       | Senha do usuário ADMIN do Autonomous Database                       |
| `TF_STATE_BUCKET`         | Nome do bucket de Object Storage usado como backend remoto           |
| `TF_STATE_NAMESPACE`      | Namespace de Object Storage da tenancy                              |
| `TF_BACKEND_ACCESS_KEY`   | Customer Secret Key (Access Key) para o endpoint S3-compatible       |
| `TF_BACKEND_SECRET_KEY`   | Customer Secret Key (Secret Key) para o endpoint S3-compatible       |

> As Customer Secret Keys são geradas em *OCI Console → Identity → Users → seu usuário → Customer Secret Keys*, e autenticam o backend Terraform contra o endpoint S3-compatible do Object Storage — não usar as mesmas credenciais do provider `oci`.

## Uso local

Pré-requisitos: [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.6, uma chave API OCI configurada e um bucket de Object Storage por ambiente para o state remoto.

```bash
cd environments/dev

# Configuração do backend remoto
cp backend.hcl.example backend.hcl   # preencha bucket, region e endpoint
export AWS_ACCESS_KEY_ID="<customer-secret-key-access>"
export AWS_SECRET_ACCESS_KEY="<customer-secret-key-secret>"
terraform init -backend-config=backend.hcl

# Variáveis do ambiente
cp terraform.tfvars.example terraform.tfvars   # preencha com valores reais

terraform plan
terraform apply
```

Repita o mesmo fluxo em `environments/hml` e `environments/prod` conforme necessário.

## Convenções

- Cada módulo em `modules/` é autocontido (`main.tf`, `variables.tf`, `outputs.tf`) e não referencia diretamente nenhum ambiente.
- Todo recurso recebe `freeform_tags` com `environment`, `managed_by` e `project` para rastreabilidade.
- Nenhum segredo ou `.tfvars`/`.tfstate` real é commitado — apenas os arquivos `*.example`.
- `terraform fmt -check -recursive` roda em toda execução de CI; formate localmente com `terraform fmt -recursive` antes de abrir um PR.

## Licença

Distribuído sob a licença MIT. Veja [LICENSE](LICENSE).
