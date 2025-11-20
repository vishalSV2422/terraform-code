terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.52.0"
    }
  }
}

provider "azurerm" {
  features {

  }
  subscription_id = "7b1837f5-2549-455e-a5f5-81bac3bafcbf"
  # Configuration options
}
