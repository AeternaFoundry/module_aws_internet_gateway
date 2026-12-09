resource "aws_internet_gateway" "internet_gateways" {
  for_each = var.internet_gateways

  region   = each.value.region
  tags     = each.value.tags
  tags_all = each.value.tags_all
  vpc_id   = each.value.vpc_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

