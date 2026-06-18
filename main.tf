resource "azurerm_resource_group" "web" {
  name     = "rg-svenitguy-web"
  location = "westeurope"

  tags = {
    Environment = "Production"
    Project     = "SvenITGuy"
    Owner       = "SvenITGuy"
  }
}

resource "azurerm_static_web_app" "web" {
  name                = "svenitguy-web"
  resource_group_name = azurerm_resource_group.web.name
  location            = "westeurope"

  tags = {
    Environment = "Production"
    Project     = "SvenITGuy"
    Service     = "StaticWebApp"
  }
}

resource "azurerm_dns_cname_record" "new" {
  provider = azurerm.dns

  name                = "new"
  zone_name           = "svenitguy.be"
  resource_group_name = var.dns_resource_group
  ttl                 = 300

  record = azurerm_static_web_app.web.default_host_name
}

resource "azurerm_static_web_app_custom_domain" "new" {
  static_web_app_id = azurerm_static_web_app.web.id
  domain_name       = "new.svenitguy.be"

  validation_type = "cname-delegation"
}