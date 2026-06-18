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