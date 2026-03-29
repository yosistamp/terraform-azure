variable "project_name" {
  description = "The name of the project"
  type = string
  default = "example"
}
variable "environment" {
  description = "The environment"
  type = string
  default = "dev"
}
variable "rgname" {
  description = "The name of the resource group"
  type = string
  default = "aks"
}
variable "location" {
  description = "The location of the resources"
  type = string
  default = "japaneast"
}

locals {
  pjname = "${var.project_name}-${var.environment}"
}