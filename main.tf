resource "azurerm_resource_provider_registration" "resource_provider_registrations" {
  for_each = var.resource_provider_registrations

  name = each.value.name

  dynamic "feature" {
    for_each = each.value.feature != null ? each.value.feature : []
    content {
      name       = feature.value.name
      registered = feature.value.registered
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

