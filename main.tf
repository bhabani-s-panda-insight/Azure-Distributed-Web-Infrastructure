module "base" {
  source = "./modules/base"

  rg_name     = var.rg_name
  rg_location = var.rg_location
}

module "network" {
  source = "./modules/network"

  rg_name     = module.base.resource_group_details.name
  rg_location = module.base.resource_group_details.location

  vnet_name     = var.vnet_name
  address_space = var.address_space

  subnets = var.subnets

  nsgs = var.nsgs
}


module "compute" {
  source = "./modules/compute"

  rg_name     = module.base.resource_group_details.name
  rg_location = module.base.resource_group_details.location
  rg_id       = module.base.resource_group_details.id

  vms             = var.vms
  admin_username  = var.admin_username
  public_key_path = var.public_key_path
  subnet_ids      = module.network.subnet_ids
}