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
  default     = "my-default-registry"
}
