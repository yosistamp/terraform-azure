resource "azurerm_resource_group" "this" {
  name     = "${local.pjname}-${var.rgname}"
  location = var.location
}