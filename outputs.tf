output "website_url" {
  description = "Die globale Azure Traffic Manager URL"
  value       = "http://${azurerm_traffic_manager_profile.tm_profile.fqdn}"
}