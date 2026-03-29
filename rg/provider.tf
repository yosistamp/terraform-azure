provider "azurerm" {
  features {}
  subscription_id = "XXXXXXXXXXXXXXXX" # FIXME: Set your subscription ID
}

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.66.0"
    }
  }

}