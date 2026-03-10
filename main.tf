module "rgroup" {
  source              = "./modules/rgroup-7290"
  resource_group_name = var.resource_group_name
  location            = var.location
}

module "network" {
  source              = "./modules/network-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
}

module "common" {
  source              = "./modules/common-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
}

module "vmlinux" {
  source              = "./modules/vmlinux-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
  subnet_id           = module.network.subnet_id
  storage_account_uri = module.common.storage_account_primary_blob_endpoint
  admin_username      = var.admin_username
  public_key_path     = var.public_key_path
  vm_size             = var.vm_size
}

module "vmwindows" {
  source              = "./modules/vmwindows-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
  subnet_id           = module.network.subnet_id
  storage_account_uri = module.common.storage_account_primary_blob_endpoint
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  vm_size             = var.vm_size
}

module "datadisk" {
  source              = "./modules/datadisk-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
  linux_vm_ids        = module.vmlinux.linux_vm_ids
  windows_vm_id       = module.vmwindows.windows_vm_id
}

module "loadbalancer" {
  source              = "./modules/loadbalancer-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
  linux_nic_ids       = module.vmlinux.linux_nic_ids
}

module "database" {
  source              = "./modules/database-7290"
  resource_group_name = module.rgroup.resource_group_name
  location            = var.location
  prefix              = var.prefix
  db_admin            = var.db_admin
  db_password         = var.db_password
}

