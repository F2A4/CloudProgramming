# Ressourcengruppe
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.primary_location
}

resource "random_string" "unique" {
  length  = var.random_suffix_length
  special = false
  upper   = false
}

# --- STANDORT 1 ---
resource "azurerm_storage_account" "sa_1" {
  name                     = "${var.primary_storage_account_prefix}${random_string.unique.result}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = var.primary_location
  account_tier             = var.storage_account_tier
  account_replication_type = var.storage_account_replication_type
}

# --- STANDORT 2 ---
resource "azurerm_storage_account" "sa_2" {
  name                     = "${var.secondary_storage_account_prefix}${random_string.unique.result}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = var.secondary_location
  account_tier             = var.storage_account_tier
  account_replication_type = var.storage_account_replication_type
}

#AZURE TRAFFIC MANAGER (DNS-Load Balancer)
resource "azurerm_traffic_manager_profile" "tm_profile" {
  name                   = "${var.traffic_manager_name_prefix}-${random_string.unique.result}"
  resource_group_name    = azurerm_resource_group.rg.name
  traffic_routing_method = var.traffic_routing_method # Leitet Nutzer zum schnellsten Standort

  dns_config {
    relative_name = "${var.traffic_manager_name_prefix}-${random_string.unique.result}"
    ttl           = var.dns_ttl
  }

  monitor_config {
    protocol                     = "HTTP"
    port                         = 80
    path                         = "/index.html"
    interval_in_seconds          = 30
    timeout_in_seconds           = 9
    tolerated_number_of_failures = 3
  }
}

# Endpoint 1 (Verknüpfung Traffic Manager mit Standort 1)
resource "azurerm_traffic_manager_external_endpoint" "ep_1" {
  name               = var.primary_endpoint_name
  profile_id         = azurerm_traffic_manager_profile.tm_profile.id
  target             = azurerm_storage_account.sa_1.primary_web_host
  endpoint_location  = azurerm_storage_account.sa_1.location
  weight             = var.endpoint_weight
}

# Endpoint 2 (Verknüpfung Traffic Manager mit Standort 2)
resource "azurerm_traffic_manager_external_endpoint" "ep_2" {
  name               = var.secondary_endpoint_name
  profile_id         = azurerm_traffic_manager_profile.tm_profile.id
  target             = azurerm_storage_account.sa_2.primary_web_host
  endpoint_location  = azurerm_storage_account.sa_2.location
  weight             = var.endpoint_weight
}