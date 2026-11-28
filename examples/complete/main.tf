resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
  numeric = true
}

module "container_registry" {
  source = "../../"

  name                      = "${var.registry_name}-${random_string.suffix.result}"
  create_proxy_cache        = true
  proxy_cache_name          = "${var.registry_name}-${random_string.suffix.result}-proxy-cache"
  proxy_cache_provider_name = "docker-hub"
  proxy_cache_url           = "https://registry-1.docker.io"
  proxy_cache_description   = "Docker Hub Proxy Cache for ${var.registry_name}"

  members = var.member_user_id != null ? {
    admin_user = {
      user_id = var.member_user_id
      role    = "developer"
    }
  } : {}

  fetch_credentials = true

  scans = var.scan_repository_id != null && var.scan_tag != null ? {
    alpine_scan = {
      repository_id = var.scan_repository_id
      tag           = var.scan_tag
    }
  } : {}
}
