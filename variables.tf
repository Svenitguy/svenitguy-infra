variable "location" {
  default = "westeurope"
}

variable "dns_subscription_id" {
  type = string
}

variable "dns_tenant_id" {
  type = string
}

variable "dns_resource_group" {
  type = string
}

variable "dns_client_id" {}

variable "dns_client_secret" {}