terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

# tells terraform to use azure as the cloud provider
provider "azurerm" {
  features {}
}

# ── VARIABLES ──────────────────────────────────────────────
# variables let you change values without editing the main code
# think of them like function parameters in Python

variable "flag" {
  default = "CTF{az_bl0b_m1sc0nf1g_pwn3d}"
}

variable "location" {
  default = "East US"
}

variable "resource_group_name" {
  default = "ironclad-ctf-rg"
}

# ── RESOURCE GROUP ─────────────────────────────────────────
# a resource group is like a folder in Azure
# everything we create goes inside it
# makes cleanup easy — delete the group, everything inside goes too

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

# ── STORAGE ACCOUNT ────────────────────────────────────────
# this is the main Azure storage service
# account_tier = "Standard" → normal speed/cost (not premium)
# account_replication_type = "LRS" → locally redundant (cheapest)
# allow_nested_items_to_be_public = true → THIS is the misconfiguration
# without this line, even public containers would be blocked at account level

resource "azurerm_storage_account" "ctf" {
  name                            = "azurevaultctfstorage"
  resource_group_name             = azurerm_resource_group.rg.name
  location                        = azurerm_resource_group.rg.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  allow_nested_items_to_be_public = true  # the misconfiguration
}

# ── BLOB CONTAINER ─────────────────────────────────────────
# a container is like a folder inside the storage account
# container_access_type = "blob" → anyone can read files inside
# "blob" access means public read on individual files
# "container" access would also allow listing — we use "blob" for realism

resource "azurerm_storage_container" "vault" {
  name                  = "vault-files"
  storage_account_name  = azurerm_storage_account.ctf.name
  container_access_type = "container"  # public read access — no auth needed
}

# ── FLAG FILE ──────────────────────────────────────────────
# uploads flag.txt directly into the public container
# source_content = the file contents written inline
# content_type = "text/plain" → tells browser to display it as text

resource "azurerm_storage_blob" "flag" {
  name                   = "flag.txt"
  storage_account_name   = azurerm_storage_account.ctf.name
  storage_container_name = azurerm_storage_container.vault.name
  type                   = "Block"
  source_content         = var.flag
  content_type           = "text/plain"
}

# ── DECOY FILES ────────────────────────────────────────────
# fake files to make the container look like a real company storage
# players will enumerate these alongside flag.txt

resource "azurerm_storage_blob" "decoy_report" {
  name                   = "Q3_report_final.pdf"
  storage_account_name   = azurerm_storage_account.ctf.name
  storage_container_name = azurerm_storage_container.vault.name
  type                   = "Block"
  source_content         = "This file is intentionally left blank."
  content_type           = "application/pdf"
}

resource "azurerm_storage_blob" "decoy_diagram" {
  name                   = "infra_diagram_v3.png"
  storage_account_name   = azurerm_storage_account.ctf.name
  storage_container_name = azurerm_storage_container.vault.name
  type                   = "Block"
  source_content         = "This file is intentionally left blank."
  content_type           = "image/png"
}

resource "azurerm_storage_blob" "decoy_backup" {
  name                   = "employee_data_backup.zip"
  storage_account_name   = azurerm_storage_account.ctf.name
  storage_container_name = azurerm_storage_container.vault.name
  type                   = "Block"
  source_content         = "This file is intentionally left blank."
  content_type           = "application/zip"
}

# ── CONTAINER INSTANCE ─────────────────────────────────────
# runs the Flask app in Azure as a Docker container
# no need to manage a full VM — Azure handles the server
# ip_address_type = "Public" → gives it a public IP players can reach
# port 5000 → same port Flask runs on

resource "azurerm_container_group" "app" {
  name                = "ironclad-ctf-app"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  ip_address_type     = "Public"
  os_type             = "Linux"

  container {
    name   = "flask-app"
    image  = "ironcladctfregistry.azurecr.io/ironclad-ctf:latest"
    cpu    = "0.5"
    memory = "0.5"

    ports {
      port     = 5000
      protocol = "TCP"
    }
  }

  image_registry_credential {
    server   = "ironcladctfregistry.azurecr.io"
    username = "ironcladctfregistry"
    password = "BWot7Fuqcv79Q1I6DTurisQ8KfdrlKCw6DgiyeD11Rbh6wxWytTSJQQJ99CCACYeBjFEqg7NAAACAZCRCQc3"
  }
}

# ── OUTPUTS ────────────────────────────────────────────────
# outputs print values to the terminal after terraform apply
# this tells you the app URL and blob URL when deploy is done

output "app_url" {
  value       = "http://${azurerm_container_group.app.ip_address}:5000"
  description = "Give this URL to CTF players"
}

output "blob_url" {
  value       = "https://${azurerm_storage_account.ctf.name}.blob.core.windows.net/${azurerm_storage_container.vault.name}/flag.txt"
  description = "The direct blob URL (spoiler - this is the answer)"
}
