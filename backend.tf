terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-bootstrap"
    storage_account_name = "sttfstateb76ffeb6"
    container_name       = "tfstate"
    key                  = "dev-workload.tfstate"
    use_oidc             = true
    use_azuread_auth     = true
  }
}