rg_name     = "lb-prac-rg"
rg_location = "Central US"

vnet_name     = "lb-prac-vnet"
address_space = "10.0.0.0/16"

subnets = {
  "snet-web" = {
    subnet_address_prefixes = ["10.0.1.0/24"]
    nsg_key                 = "snet-web"

  }
}

nsgs = {
  "snet-web" = {
    nsg_name = "nsg-web"

    rules = {
      "allow-http" = {
        priority               = 100
        destination_port_range = "80"
        source_address_prefix  = "*"
      }

      "allow-ssh" = {
        priority               = 110
        destination_port_range = "22"
        source_address_prefix  = "0.0.0.0"
      }

      "allow-lb-probe" = {
        priority               = 120
        destination_port_range = "80"
        source_address_prefix  = "AzureLoadBalancer"
      }
      
      "allow-all" = {
        priority               = 130
        destination_port_range = "*"
        source_address_prefix  = "*"
      }
    }
  }
}

vms = {
  web01 = {
    vm_name    = "vm-web-01"
    vm_size    = "Standard_B2als_v2"
    subnet_key = "snet-web"
  }

  web02 = {
    vm_name    = "vm-web-02"
    vm_size    = "Standard_B2als_v2"
    subnet_key = "snet-web"
  }

  web03 = {
    vm_name    = "vm-web-03"
    vm_size    = "Standard_B2als_v2"
    subnet_key = "snet-web"
  }

  web04 = {
    vm_name    = "vm-web-04"
    vm_size    = "Standard_B2als_v2"
    subnet_key = "snet-web"
  }
}

admin_username  = "azureadmin"
public_key_path = "./keys/azure_lab.pub"


pip_name = "lb-prac-pip"

lb_name = "lb-prac-lb"

f_ip_name = "lb-prac-lb-fconfig"
