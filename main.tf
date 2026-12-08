module "base" {
  source = "./modules/base"

  rg_name     = var.rg_name
  rg_location = var.rg_location
}