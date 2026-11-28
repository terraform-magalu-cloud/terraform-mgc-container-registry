variable "create" {
  description = "Controls if Container Registry resources should be created."
  type        = bool
  default     = true
}

variable "name" {
  description = "The name of the container registry. Must contain only lowercase alphanumeric characters, numbers, and hyphens."
  type        = string
  default     = ""

  validation {
    condition     = var.name == "" || can(regex("^[a-z0-9][a-z0-9-]{1,61}[a-z0-9]$", var.name))
    error_message = "The registry name must start and end with an alphanumeric character, contain only lowercase letters, digits and hyphens, and be between 3 and 63 characters long."
  }
}

variable "proxy_cache_id" {
  description = "The ID of an existing proxy cache to associate with the container registry. Mutually exclusive with create_proxy_cache."
  type        = string
  default     = null
}

variable "create_proxy_cache" {
  description = "Whether to create a dedicated proxy cache for this registry."
  type        = bool
  default     = false
}

variable "proxy_cache_name" {
  description = "Name for the dedicated proxy cache. If not provided, defaults to '{var.name}-proxy-cache'."
  type        = string
  default     = null
}

variable "proxy_cache_provider_name" {
  description = "The upstream provider name for the proxy cache (e.g. 'docker-hub'). Required when create_proxy_cache is true."
  type        = string
  default     = "docker-hub"
}

variable "proxy_cache_url" {
  description = "The upstream registry URL for the proxy cache (e.g. 'https://registry-1.docker.io'). Required when create_proxy_cache is true."
  type        = string
  default     = "https://registry-1.docker.io"
}

variable "proxy_cache_description" {
  description = "Description for the dedicated proxy cache."
  type        = string
  default     = null
}

variable "members" {
  description = "Map of members to associate with the registry. Key is an arbitrary identifier, value contains user_id and role ('developer' or 'guest')."
  type = map(object({
    user_id = string
    role    = optional(string, "guest")
  }))
  default = {}

  validation {
    condition = alltrue([
      for m in var.members : contains(["developer", "guest"], try(m.role, "guest"))
    ])
    error_message = "The role must be either 'developer' or 'guest'."
  }
}

variable "scans" {
  description = <<EOF
Map of vulnerability scans to trigger for images in the registry based on tag.
Key is an arbitrary identifier.
Attributes:
  - tag: (string, required) Tag of the image to scan (e.g. 'latest', 'v1.0.0').
  - repository_id: (string, optional) UUID of the repository. If omitted or null, defaults to the created container registry ID.
EOF
  type = map(object({
    tag           = string
    repository_id = optional(string, null)
  }))
  default = {}
}


variable "fetch_credentials" {
  description = "Whether to fetch registry credentials using the data source mgc_container_credentials."
  type        = bool
  default     = false
}
