output "id" {
  description = "The ID of the container registry."
  value       = try(mgc_container_registries.this[0].id, null)
}

output "name" {
  description = "The name of the container registry."
  value       = try(mgc_container_registries.this[0].name, null)
}

output "proxy_cache_id" {
  description = "The proxy cache ID associated with the registry."
  value       = var.create_proxy_cache ? try(mgc_container_registry_proxy_cache.this[0].id, null) : var.proxy_cache_id
}

output "members" {
  description = "Map of created registry members."
  value = {
    for k, v in mgc_container_registry_member.this : k => {
      id          = v.id
      registry_id = v.registry_id
      user_id     = v.user_id
      role        = v.role
    }
  }
}

output "scans" {
  description = "Map of triggered container registry vulnerability scans."
  value = {
    for k, v in mgc_container_registry_scan.this : k => {
      id               = v.id
      repository_id    = v.repository_id
      tag              = v.input_tag
      status           = v.status
      digest           = v.digest
      os               = v.os
      architecture     = v.architecture
      severity_summary = v.severity_summary
      created_at       = v.created_at
      finished_at      = v.finished_at
    }
  }
}

output "credentials" {
  description = "Registry access credentials (if fetch_credentials is true)."
  value = var.fetch_credentials && length(data.mgc_container_credentials.this) > 0 ? {
    username = data.mgc_container_credentials.this[0].username
    email    = data.mgc_container_credentials.this[0].email
    password = data.mgc_container_credentials.this[0].password
  } : null
  sensitive = true
}
