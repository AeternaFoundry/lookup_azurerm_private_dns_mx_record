data "azurerm_private_dns_mx_record" "private_dns_mx_record_lookup" {
  for_each = var.private_dns_mx_record_lookup

  resource_group_name = each.value.resource_group_name
  zone_name           = each.value.zone_name
  name                = each.value.name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

