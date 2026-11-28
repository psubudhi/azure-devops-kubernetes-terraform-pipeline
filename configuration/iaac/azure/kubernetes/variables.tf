variable "subscription_id" {
  description = "Azure subscription ID selected in Azure CLI."
  type        = string
}

variable "environment" {
  description = "Deployment environment label."
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region for the temporary AKS deployment."
  type        = string
  default     = "East US"
}

variable "node_count" {
  description = "Smallest node count for this short-lived development cluster."
  type        = number
  default     = 1

  validation {
    condition     = var.node_count >= 1 && var.node_count <= 3
    error_message = "For this temporary deployment, node_count must be between 1 and 3."
  }
}

variable "vm_size" {
  description = "AKS Linux worker node size."
  type        = string
  default     = "Standard_D2as_v4"
}

variable "dns_prefix" {
  description = "Base for the AKS DNS prefix; Terraform appends a unique suffix."
  type        = string
  default     = "in28-aks"
}

variable "cluster_name" {
  description = "Base for the AKS cluster name; Terraform appends a unique suffix."
  type        = string
  default     = "aks-in28"
}

variable "resource_group" {
  description = "Base for the AKS resource group name; Terraform appends a unique suffix."
  type        = string
  default     = "rg-in28-aks-dev"
}

variable "use_oidc_auth" {
  description = "Use OIDC federation for Azure DevOps; local runs use Azure CLI authentication."
  type        = bool
  default     = false
}
