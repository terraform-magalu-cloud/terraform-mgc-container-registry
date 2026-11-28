variable "api_key" {
  description = "Magalu Cloud API Key. If not set, the provider reads from MGC_API_KEY environment variable."
  type        = string
  default     = null
  sensitive   = true
}

variable "region" {
  description = "Magalu Cloud region"
  type        = string
  default     = "br-se1"
}

variable "registry_name" {
  description = "Name of the container registry"
  type        = string
  default     = "my-complete-registry"
}

variable "member_user_id" {
  description = "Optional additional Magalu Cloud user UUID to associate as a member. The creator user is automatically a member upon creation. Default is null."
  type        = string
  default     = null
}

variable "scan_repository_id" {
  description = "Optional repository UUID to scan. Must be a repository that exists inside this registry. Default is null."
  type        = string
  default     = null
}

variable "scan_tag" {
  description = "Optional tag or digest of the image to scan. Default is null."
  type        = string
  default     = "latest"
}
