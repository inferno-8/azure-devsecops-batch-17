module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "container_registry" {
  depends_on           = [module.resource_group]
  source               = "../../modules/azurerm_container_registry"
  container_registries = var.container_registries
}

module "key_vault" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_key_vault"
  key_vaults = var.key_vaults
}

module "kubernetes_cluster" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_kubernetes_cluster"

  name                = "todo-aks-dev"
  location            = var.rgs["rg1"].location
  resource_group_name = var.rgs["rg1"].name

  default_node_pool = {
    name       = "agentpool"
    vm_size    = "Standard_DS2_v2"
    node_count = 1
  }

  dns_prefix = "todoaksdev"

  tags = {
    env = "dev"
  }
}
