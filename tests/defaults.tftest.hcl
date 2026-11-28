# Mock provider config for unit testing
provider "mgc" {
  api_key = "00000000-0000-4000-8000-000000000000"
  region  = "br-se1"
}

variables {
  name = "test-registry-default"
}

run "verify_defaults" {
  command = plan

  assert {
    condition     = length(mgc_container_registries.this) == 1
    error_message = "Container registry should be planned for creation"
  }

  assert {
    condition     = mgc_container_registries.this[0].name == "test-registry-default"
    error_message = "Registry name does not match input"
  }

  assert {
    condition     = length(mgc_container_registry_proxy_cache.this) == 0
    error_message = "Proxy cache should not be created by default"
  }

  assert {
    condition     = length(mgc_container_registry_member.this) == 0
    error_message = "No registry members should be created by default"
  }
}
