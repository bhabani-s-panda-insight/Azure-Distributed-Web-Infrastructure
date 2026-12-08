terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-prac-rg2"
    storage_account_name = "backendstr1"
    container_name       = "backend-lb"
    key                  = "terraform.tfstate"

    use_azuread_auth = true
    # use_cli          = true
  }
}