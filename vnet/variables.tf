variable "pjname" {
  description = "プロジェクト名称"
  default = "example"
}

variable "environment" {
  description = "環境名称"
  default = "dev"
}

variable "location" {
  description = "リージョン名称 ex) japaneast"
  default = "japaneast"
}

variable "rgname" {
  description = "リソースグループ名称"
  default = "example-dev-aks"
}

variable "vnet_name" {
  description = "VNET名称"
  default = "aks"
}

variable "vnet_cidr" {
  description = "VNET CIDR"
  default = "192.168.0.0/16"
}

locals {
  pjname = "${local.pjname}-${var.environment}"
}