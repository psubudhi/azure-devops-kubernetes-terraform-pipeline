terraform {
  required_version = ">= 1.6.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  backend "azurerm" {
    use_azuread_auth = true
  }
}

provider "azurerm" {
  features {}
  use_cli         = !var.use_oidc_auth
  use_oidc        = var.use_oidc_auth
  subscription_id = var.subscription_id
}

provider "random" {}

resource "random_string" "suffix" {
  length  = 5
  lower   = true
  upper   = false
  numeric = true
  special = false
}

resource "azurerm_resource_group" "resource_group" {
  name     = "${var.resource_group}-${random_string.suffix.result}"
  location = var.location

  tags = {
    Environment = var.environment
    Project     = "in28minutes-aks"
    ManagedBy   = "Terraform"
  }
}

resource "azurerm_kubernetes_cluster" "cluster" {
  name                = "${var.cluster_name}-${random_string.suffix.result}"
  location            = azurerm_resource_group.resource_group.location
  resource_group_name = azurerm_resource_group.resource_group.name
  dns_prefix          = "${var.dns_prefix}-${random_string.suffix.result}"
  sku_tier            = "Free"

  default_node_pool {
    name                 = "system"
    node_count           = var.node_count
    vm_size              = var.vm_size
    os_disk_type         = "Managed"
    os_disk_size_gb      = 64
    auto_scaling_enabled = false
    type                 = "VirtualMachineScaleSets"
  }

  identity {
    type = "SystemAssigned"
  }

  role_based_access_control_enabled = true

  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
    outbound_type     = "loadBalancer"
  }

  tags = {
    Environment = var.environment
    Project     = "in28minutes-aks"
    ManagedBy   = "Terraform"
  }
}
