output "registry_id" {
  description = "ID of the created container registry"
  value       = module.container_registry.id
}

output "registry_name" {
  description = "Name of the created container registry"
  value       = module.container_registry.name
}
