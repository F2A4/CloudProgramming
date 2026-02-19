terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
  # Info: Credentials werden nicht im Code gespeichert,
  # sondern sicher über "az login" in der CLI geladen.
}