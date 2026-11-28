resource "mgc_container_registry_proxy_cache" "this" {
  count = var.create && var.create_proxy_cache ? 1 : 0

  name          = coalesce(var.proxy_cache_name, "${var.name}-proxy-cache")
  provider_name = var.proxy_cache_provider_name
  url           = var.proxy_cache_url
  description   = var.proxy_cache_description
}

resource "mgc_container_registries" "this" {
  count = var.create ? 1 : 0

  name           = var.name
  proxy_cache_id = var.create_proxy_cache ? try(mgc_container_registry_proxy_cache.this[0].id, null) : var.proxy_cache_id
}

resource "mgc_container_registry_member" "this" {
  for_each = var.create ? var.members : {}

  registry_id = mgc_container_registries.this[0].id
  user_id     = each.value.user_id
  role        = try(each.value.role, "guest")
}

resource "mgc_container_registry_scan" "this" {
  for_each = var.create ? var.scans : {}

  registry_id   = mgc_container_registries.this[0].id
  repository_id = coalesce(each.value.repository_id, mgc_container_registries.this[0].id)
  digest_or_tag = each.value.tag
}

data "mgc_container_credentials" "this" {
  count = var.create && var.fetch_credentials ? 1 : 0

  depends_on = [mgc_container_registries.this]
}
