terraform {
    required_providers {
      azurerm = {
        source  = "hashicorp/azurerm"
        version = "<=4.65.0"
      }
    }
}

provider "azurerm" {
  features {}   
}

variable "rg_names"{
    type = map(string)
}


resource "azurerm_resource_group" "rgs" {
  for_each = var.rg_names
  name     = each.key 
  location = each.value
}

