# Ressourcengruppe
resource "azurerm_resource_group" "rg" {
  name     = "rg-cloudcomputing-helloworld"
  location = "germanywestcentral"
}

resource "random_string" "unique" {
  length  = 6
  special = false
  upper   = false
}

# --- STANDORT 1 ---
resource "azurerm_storage_account" "sa_1" {
  name                     = "stloc1${random_string.unique.result}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = "germanywestcentral"
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

# --- STANDORT 2 ---
resource "azurerm_storage_account" "sa_2" {
  name                     = "stloc2${random_string.unique.result}"
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = "swedencentral"
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

#AZURE TRAFFIC MANAGER (DNS-Load Balancer)
resource "azurerm_traffic_manager_profile" "tm_profile" {
  name                   = "tm-helloworld-${random_string.unique.result}"
  resource_group_name    = azurerm_resource_group.rg.name
  traffic_routing_method = "Performance" # Leitet Nutzer zum schnellsten Standort

  dns_config {
    relative_name = "tm-helloworld-${random_string.unique.result}"
    ttl           = 100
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
  name               = "endpoint-loc1"
  profile_id         = azurerm_traffic_manager_profile.tm_profile.id
  target             = azurerm_storage_account.sa_1.primary_web_host
  endpoint_location  = azurerm_storage_account.sa_1.location
  weight             = 100
}

# Endpoint 2 (Verknüpfung Traffic Manager mit Standort 2)
resource "azurerm_traffic_manager_external_endpoint" "ep_2" {
  name               = "endpoint-loc2"
  profile_id         = azurerm_traffic_manager_profile.tm_profile.id
  target             = azurerm_storage_account.sa_2.primary_web_host
  endpoint_location  = azurerm_storage_account.sa_2.location
  weight             = 100
}