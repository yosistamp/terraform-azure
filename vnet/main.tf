resource "azurerm_virtual_network" "this" {
  name                = "${local.pjname}-${var.vnet_name}"
  resource_group_name = var.rgname
  location            = var.location
  address_space       = [var.vnet_cidr]
  dns_servers         = []
  tags                = {}
}
