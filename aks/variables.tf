variable "project_name" {
  description = "プロジェクト名称"
  type = string
  default = "example"
}

variable "environment" {
  description = "環境名称"
  type = string
  default = "dev"
}

variable "location" {
  description = "リージョン名称"
  type = string
  default = "japaneast"
}

variable "rgname" {
  description = "リソースグループ名称"
  type = string
  default = "example-dev-aks"
}

variable "cluster_name" {
  description = "AKSクラスター名称"
  type = string
  default = "exampleaks"
}

variable "is_private_cluster" {
  description = "Private Clusterとするかどうか"
  type = bool
  default = false  
}
variable "dns_prefix" {
  description = "DNSプレフィックス"
  type = string
  default = "akscluster"
}

variable "enable_aci" {
  description = "ACI Connectorの有効化 短時間の急なスパイクやバッチなどのワークロードがある場合は有効化を推奨する"
  type = bool
  default = false  
}

variable "aci_subnet_name" {
  description = "ACI Connector用のサブネット名"
  type = string
  default = null
}

variable "automatic_upgrade_channel" {
  description = "AKSの自動アップグレードチャネル (none, patch（パッチバージョンを自動適用）, rapid（最新のマイナーバージョンを自動適用）, stable（最新のマイナーバージョン-1を自動適用）, node-image（最新のノードイメージを自動適用）)"
  type = string
  default = "patch"
}

variable "vnet_name" {
  description = "VNET名称"
  type = string
  default = "example-dev-aks"
}

variable "subnet_cidrs" {
  description = "サブネットのCIDR"
  type = list(string)
  default = ["192.168.0.0/24", "192.168.1.0/24"]
}

variable "subnet_names" {
  description = "サブネット名"
  type = list(string)
  default = ["aks-subnet1", "aks-subnet2"]
}

variable "cluster_inbound_http_port_range" {
  description = "クラスタの受信HTTPポート範囲"
  type = string
  default = "162.120.185.20/32"
}

variable "tags" {
  type    = map(string)
  default = {}
}
variable "agents_labels" {
  type = map(string)
  default = {
    "nodepool" = "defaultnodepool"
  }
}

variable "agents_tags" {
  type = map(string)
  default = {
    "Agent" = "defaultnodepoolagent"
  }
}
variable "kubernetes_version" {
  description = "Kubernetesのバージョン"
  type = string
  default = "1.33.7"
}
variable "node_vm_size" {
  description = "ノードのVMサイズ"
  type = string
  default = "Standard_D2s_v3"
}
variable "node_os_disk_size_gb" {
  description = "ノードのOSディスクサイズ（GB）"
  type = number
  default = 30
}
variable "node_count" {
  description = "ノードの数"
  type = number
  default = 1
}

variable "max_pods" {
  description = "ノードあたりの最大Pod数"
  type = number
  default = null
}

variable "log_analytics_workspace_retention_in_days" {
  description = "Log Analytics Workspaceのデータ保持期間（日数）"
  type = number
  default = 30
}

variable "provisioning_mode" {
  description = "プロビジョニングモード"
  type        = string
  default     = "Auto" # "Auto" or "Manual"
}
variable "enable_service_mesh" {
  description = "サービスメッシュ（Istio）の有効化"
  type = bool
  default = false
}
variable "revisions" {
  description = "Istioのリビジョン"
  type        = list(string)
  default     = []
}

variable "sku_tier" {
  description = "AKSのSKU Tier （Free or Standard or Premium） ref: https://learn.microsoft.com/ja-jp/azure/aks/free-standard-pricing-tiers"
  type        = string
  default     = "Free"
}

locals {
  pjname = "${var.project_name}-${var.environment}"
}