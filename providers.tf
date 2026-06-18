terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

########################################
# Tenant B (infra / Static Web App)
########################################
provider "azurerm" {
  features {}
}

########################################
# Tenant A (DNS - CROSS TENANT)
########################################
provider "azurerm" {
  alias = "dns"
  features {}

  subscription_id = var.dns_subscription_id
  tenant_id       = var.dns_tenant_id

  client_id       = var.dns_client_id
  client_secret   = var.dns_client_secret

  skip_provider_registration = true
}