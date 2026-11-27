output "cluster_name" {
  description = "Name of the AKS cluster."
  value       = azurerm_kubernetes_cluster.cluster.name
}

output "resource_group_name" {
  description = "Resource group containing the AKS cluster and node resources."
  value       = azurerm_resource_group.resource_group.name
}

output "location" {
  description = "Azure region used for this deployment."
  value       = azurerm_resource_group.resource_group.location
}
