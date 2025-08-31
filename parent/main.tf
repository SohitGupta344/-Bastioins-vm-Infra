module "resource_group" {
  source   = "../modules/resource_group"
  name     = "my-rg"
  location = "Japan East"
}

module "virtual_network" {
  source              = "../modules/virtual_network"
  name                = "my-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = "Japan East"
  resource_group_name = module.resource_group.resource_group_name
}

module "subnet" {
  source                = "../modules/subnet"
  name                  = "AzureBastionSubnet"
  resource_group_name   = module.resource_group.resource_group_name
  virtual_network_name  = module.virtual_network.name
  address_prefixes      = ["10.0.1.0/24"]
}

module "vm_subnet" {
  source               = "../modules/subnet"
  name                 = "vm-subnet"
  resource_group_name  = module.resource_group.resource_group_name
  virtual_network_name = module.virtual_network.name
  address_prefixes     = ["10.0.2.0/24"]
}


module "public_ip" {
  source              = "../modules/public_ip"
  name                = "my-public-ip"
  location            = "Japan East"
  resource_group_name = module.resource_group.resource_group_name
  allocation_method   = "Static"
}

module "vm" {
  source               = "../modules/vm"
  name                 = "my-vm"
  resource_group_name  = module.resource_group.resource_group_name
  location             = "Japan East"
  size                 = "Standard_B1s"
  admin_username       = "azureuser"
  admin_password       = "Password123!"
  publisher            = "Canonical"
  offer                = "UbuntuServer"
  sku                  = "18.04-LTS"
  nic_name             = "my-nic"
  nic_ip_config_name   = "my-nic-ipconfig"
  subnet_id            = module.vm_subnet.subnet_id
}
module "bastion" {
  source                  = "../modules/bastion"
  name                    = "my-bastion"
  location                = "Japan East"
  resource_group_name     = module.resource_group.resource_group_name
  ip_configuration_name   = "my-bastion-ipconfig"
  subnet_id               = module.subnet.subnet_id
  public_ip_address_id    = module.public_ip.public_ip_id
}
