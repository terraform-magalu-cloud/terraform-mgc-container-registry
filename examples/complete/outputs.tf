output "registry_id" {
  description = "ID of the created container registry"
  value       = module.container_registry.id
}

output "registry_name" {
  description = "Name of the created container registry"
  value       = module.container_registry.name
}

output "proxy_cache_id" {
  description = "ID of the created proxy cache"
  value       = module.container_registry.proxy_cache_id
}

output "members" {
  description = "Configured members for the registry"
  value       = module.container_registry.members
}

output "credentials" {
  description = "Container registry credentials"
  value       = module.container_registry.credentials
  sensitive   = true
}

output "scans" {
  description = "Vulnerability scans triggered for the registry images"
  value       = module.container_registry.scans
}
