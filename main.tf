terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.79.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  features {}
}

terraform {
  backend "azurerm" {
    resource_group_name  = "terraform-backend-rg"
    storage_account_name = "tfstatesainath001"
    container_name       = "tfstate"
    key                  = "prod.terraform.tfstate"
  }
}