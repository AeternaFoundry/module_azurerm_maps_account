resource "azurerm_maps_account" "maps_accounts" {
  for_each = var.maps_accounts

  location                     = each.value.location
  name                         = each.value.name
  resource_group_name          = each.value.resource_group_name
  sku_name                     = each.value.sku_name
  local_authentication_enabled = each.value.local_authentication_enabled
  tags                         = each.value.tags

  dynamic "cors" {
    for_each = each.value.cors != null ? [each.value.cors] : []
    content {
      allowed_origins = cors.value.allowed_origins
    }
  }

  dynamic "data_store" {
    for_each = each.value.data_store != null ? each.value.data_store : []
    content {
      storage_account_id = data_store.value.storage_account_id
      unique_name        = data_store.value.unique_name
    }
  }

  dynamic "identity" {
    for_each = each.value.identity != null ? [each.value.identity] : []
    content {
      identity_ids = identity.value.identity_ids
      type         = identity.value.type
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

