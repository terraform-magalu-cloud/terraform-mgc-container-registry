resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
  numeric = true
}

module "container_registry" {
  source = "../../"

  name = "${var.registry_name}-${random_string.suffix.result}"
}
