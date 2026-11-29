output "id" {
	description = "AKS cluster resource ID."
	value       = azurerm_kubernetes_cluster.this.id
}

output "fqdn" {
	description = "AKS cluster API server FQDN."
	value       = azurerm_kubernetes_cluster.this.fqdn
}

output "kube_admin_config_raw" {
	description = "Raw kubeconfig for the AKS admin user."
	value       = azurerm_kubernetes_cluster.this.kube_admin_config_raw
}
