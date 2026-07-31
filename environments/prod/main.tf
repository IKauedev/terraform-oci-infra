locals {
  environment = "prod"

  freeform_tags = {
    environment = local.environment
    managed_by  = "terraform"
    project     = "terraform-oci-infra"
  }
}

module "iam" {
  source = "../../modules/iam"

  tenancy_ocid     = var.tenancy_ocid
  environment      = local.environment
  ci_user_ocid     = var.ci_user_ocid
  admin_group_name = "grp-admins-prod"
  freeform_tags    = local.freeform_tags
}

module "network" {
  source = "../../modules/network"

  compartment_id       = module.iam.compartment_id
  environment          = local.environment
  vcn_cidr             = var.vcn_cidr
  public_subnet_cidr   = var.public_subnet_cidr
  private_subnet_cidr  = var.private_subnet_cidr
  dns_label            = "prod"
  freeform_tags        = local.freeform_tags
}

module "compute" {
  source = "../../modules/compute"

  compartment_id       = module.iam.compartment_id
  environment          = local.environment
  availability_domain  = var.availability_domain
  subnet_id            = module.network.private_subnet_id
  image_id             = var.compute_image_id
  shape                = "VM.Standard.E4.Flex"
  ocpus                = 4
  memory_in_gbs        = 32
  pool_size            = 3
  ssh_public_key       = var.ssh_public_key
  freeform_tags        = local.freeform_tags
}

module "oke" {
  source = "../../modules/oke"

  compartment_id       = module.iam.compartment_id
  environment          = local.environment
  vcn_id               = module.network.vcn_id
  kubernetes_version   = var.oke_kubernetes_version
  node_pool_subnet_id  = module.network.private_subnet_id
  endpoint_subnet_id   = module.network.private_subnet_id
  availability_domain  = var.availability_domain
  node_shape           = "VM.Standard.E4.Flex"
  node_ocpus           = 4
  node_memory_in_gbs   = 32
  node_pool_size       = 5
  node_image_id        = var.oke_node_image_id
  ssh_public_key       = var.ssh_public_key
  freeform_tags        = local.freeform_tags
}

module "database" {
  source = "../../modules/database"

  compartment_id           = module.iam.compartment_id
  environment              = local.environment
  db_name                  = "proddb"
  admin_password           = var.db_admin_password
  cpu_core_count           = 4
  data_storage_size_in_tbs = 2
  is_free_tier             = false
  is_auto_scaling_enabled  = true
  freeform_tags            = local.freeform_tags
}

module "storage" {
  source = "../../modules/storage"

  compartment_id      = module.iam.compartment_id
  environment          = local.environment
  bucket_name           = var.storage_bucket_name
  enable_versioning     = true
  create_block_volume   = true
  availability_domain   = var.availability_domain
  block_volume_size_in_gbs = 200
  freeform_tags         = local.freeform_tags
}

module "load_balancer" {
  source = "../../modules/load_balancer"

  compartment_id       = module.iam.compartment_id
  environment          = local.environment
  subnet_ids           = [module.network.public_subnet_id]
  is_private           = false
  min_bandwidth_mbps   = 50
  max_bandwidth_mbps   = 500
  backend_ips          = []
  freeform_tags        = local.freeform_tags
}
