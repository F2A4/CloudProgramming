variable "resource_group_name" {
  description = "Name der Azure Resource Group."
  type        = string
  default     = "rg-cloudcomputing-helloworld"
}

variable "primary_location" {
  description = "Primarer Azure-Standort (z. B. germanywestcentral)."
  type        = string
  default     = "germanywestcentral"
}

variable "secondary_location" {
  description = "Sekundarer Azure-Standort fur den zweiten Storage-Endpoint."
  type        = string
  default     = "swedencentral"
}

variable "random_suffix_length" {
  description = "Lange des zufalligen Suffixes fur globale Namen."
  type        = number
  default     = 6

  validation {
    condition     = var.random_suffix_length >= 4 && var.random_suffix_length <= 12
    error_message = "random_suffix_length muss zwischen 4 und 12 liegen."
  }
}

variable "primary_storage_account_prefix" {
  description = "Prefix fur den Storage Account im primaren Standort (nur Kleinbuchstaben/Zahlen)."
  type        = string
  default     = "stloc1"

  validation {
    condition     = can(regex("^[a-z0-9]{3,18}$", var.primary_storage_account_prefix))
    error_message = "primary_storage_account_prefix muss 3-18 Zeichen haben und nur [a-z0-9] enthalten."
  }
}

variable "secondary_storage_account_prefix" {
  description = "Prefix fur den Storage Account im sekundaren Standort (nur Kleinbuchstaben/Zahlen)."
  type        = string
  default     = "stloc2"

  validation {
    condition     = can(regex("^[a-z0-9]{3,18}$", var.secondary_storage_account_prefix))
    error_message = "secondary_storage_account_prefix muss 3-18 Zeichen haben und nur [a-z0-9] enthalten."
  }
}

variable "storage_account_tier" {
  description = "Account-Tier fur Storage Accounts."
  type        = string
  default     = "Standard"

  validation {
    condition     = contains(["Standard", "Premium"], var.storage_account_tier)
    error_message = "storage_account_tier muss 'Standard' oder 'Premium' sein."
  }
}

variable "storage_account_replication_type" {
  description = "Replikationstyp fur Storage Accounts."
  type        = string
  default     = "LRS"

  validation {
    condition     = contains(["LRS", "GRS", "RAGRS", "ZRS", "GZRS", "RAGZRS"], var.storage_account_replication_type)
    error_message = "storage_account_replication_type muss einer der bekannten Azure-Werte sein (z. B. LRS, GRS, ZRS)."
  }
}

variable "traffic_manager_name_prefix" {
  description = "Prefix fur Azure Traffic Manager Name und DNS Relative Name."
  type        = string
  default     = "tm-helloworld"

  validation {
    condition     = can(regex("^[a-z0-9-]{3,40}$", var.traffic_manager_name_prefix))
    error_message = "traffic_manager_name_prefix muss 3-40 Zeichen haben und nur [a-z0-9-] enthalten."
  }
}

variable "traffic_routing_method" {
  description = "Routing-Methode fur Traffic Manager."
  type        = string
  default     = "Performance"

  validation {
    condition     = contains(["Performance", "Weighted", "Priority", "Geographic", "MultiValue", "Subnet"], var.traffic_routing_method)
    error_message = "traffic_routing_method muss ein gultiger Traffic-Manager-Wert sein."
  }
}

variable "dns_ttl" {
  description = "DNS TTL fur Traffic Manager in Sekunden."
  type        = number
  default     = 100

  validation {
    condition     = var.dns_ttl >= 30 && var.dns_ttl <= 2147483647
    error_message = "dns_ttl muss zwischen 30 und 2147483647 liegen."
  }
}

variable "primary_endpoint_name" {
  description = "Name des primaren Traffic-Manager-Endpunkts."
  type        = string
  default     = "endpoint-loc1"
}

variable "secondary_endpoint_name" {
  description = "Name des sekundaren Traffic-Manager-Endpunkts."
  type        = string
  default     = "endpoint-loc2"
}

variable "endpoint_weight" {
  description = "Gewichtung fur beide Endpunkte bei Weighted Routing."
  type        = number
  default     = 100

  validation {
    condition     = var.endpoint_weight >= 1 && var.endpoint_weight <= 1000
    error_message = "endpoint_weight muss zwischen 1 und 1000 liegen."
  }
}

