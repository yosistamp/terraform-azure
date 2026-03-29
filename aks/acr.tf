resource "azurerm_container_registry" "acr" {
  name                = var.cluster_name
  resource_group_name = var.rgname
  location            = var.location
  sku                 = "Standard"
  tags                = {}
}
