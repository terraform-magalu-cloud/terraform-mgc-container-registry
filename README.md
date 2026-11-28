<img title="Magalu Cloud" alt="Logo da Magalu Cloud" src="https://raw.githubusercontent.com/terraform-magalu-cloud/.github/61d26ff88c3d74c97d46c0957afd36894b8bbed1/profile/img/magalu.png" width="100" height="100">  <img title="Terraform" alt="Logo do Terraform" src="https://raw.githubusercontent.com/terraform-magalu-cloud/.github/61d26ff88c3d74c97d46c0957afd36894b8bbed1/profile/img/terraform.png" width="100" height="100">

[![License](https://img.shields.io/github/license/terraform-magalu-cloud/terraform-mgc-container-registry?style=flat-square)](LICENSE)
[![Release](https://img.shields.io/github/v/release/terraform-magalu-cloud/terraform-mgc-container-registry?style=flat-square)](https://github.com/terraform-magalu-cloud/terraform-mgc-container-registry/releases)
[![Terraform Version](https://img.shields.io/badge/Terraform-%3E%3D%201.5.0-623CE4.svg?logo=terraform&style=flat-square)](https://www.terraform.io/)
[![MGC Version](https://img.shields.io/badge/MGC%20Provider-%3E%3D%200.56.0-0086FF.svg?style=flat-square)](https://registry.terraform.io/providers/MagaluCloud/mgc/latest)

## Summary
Terraform module to provision and manage a **Container Registry** on **Magalu Cloud (MGC)**, supporting proxy cache integration, member RBAC management, and credential retrieval.

This module is maintained by the community. If you want to contribute, check our repository:
[terraform-magalu-cloud/how-can-help](https://github.com/terraform-magalu-cloud/how-can-help)

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_mgc"></a> [mgc](#requirement\_mgc) | >= 0.56.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_mgc"></a> [mgc](#provider\_mgc) | >= 0.56.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [mgc_container_registries.this](https://registry.terraform.io/providers/MagaluCloud/mgc/latest/docs/resources/container_registries) | resource |
| [mgc_container_registry_member.this](https://registry.terraform.io/providers/MagaluCloud/mgc/latest/docs/resources/container_registry_member) | resource |
| [mgc_container_registry_proxy_cache.this](https://registry.terraform.io/providers/MagaluCloud/mgc/latest/docs/resources/container_registry_proxy_cache) | resource |
| [mgc_container_registry_scan.this](https://registry.terraform.io/providers/MagaluCloud/mgc/latest/docs/resources/container_registry_scan) | resource |
| [mgc_container_credentials.this](https://registry.terraform.io/providers/MagaluCloud/mgc/latest/docs/data-sources/container_credentials) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Controls if Container Registry resources should be created. | `bool` | `true` | no |
| <a name="input_create_proxy_cache"></a> [create\_proxy\_cache](#input\_create\_proxy\_cache) | Whether to create a dedicated proxy cache for this registry. | `bool` | `false` | no |
| <a name="input_fetch_credentials"></a> [fetch\_credentials](#input\_fetch\_credentials) | Whether to fetch registry credentials using the data source mgc\_container\_credentials. | `bool` | `false` | no |
| <a name="input_members"></a> [members](#input\_members) | Map of members to associate with the registry. Key is an arbitrary identifier, value contains user\_id and role ('developer' or 'guest'). | <pre>map(object({<br>    user_id = string<br>    role    = optional(string, "guest")<br>  }))</pre> | `{}` | no |
| <a name="input_name"></a> [name](#input\_name) | The name of the container registry. Must contain only lowercase alphanumeric characters, numbers, and hyphens. | `string` | `""` | no |
| <a name="input_proxy_cache_description"></a> [proxy\_cache\_description](#input\_proxy\_cache\_description) | Description for the dedicated proxy cache. | `string` | `null` | no |
| <a name="input_proxy_cache_id"></a> [proxy\_cache\_id](#input\_proxy\_cache\_id) | The ID of an existing proxy cache to associate with the container registry. Mutually exclusive with create\_proxy\_cache. | `string` | `null` | no |
| <a name="input_proxy_cache_name"></a> [proxy\_cache\_name](#input\_proxy\_cache\_name) | Name for the dedicated proxy cache. If not provided, defaults to '{var.name}-proxy-cache'. | `string` | `null` | no |
| <a name="input_proxy_cache_provider_name"></a> [proxy\_cache\_provider\_name](#input\_proxy\_cache\_provider\_name) | The upstream provider name for the proxy cache (e.g. 'docker-hub'). Required when create\_proxy\_cache is true. | `string` | `"docker-hub"` | no |
| <a name="input_proxy_cache_url"></a> [proxy\_cache\_url](#input\_proxy\_cache\_url) | The upstream registry URL for the proxy cache (e.g. 'https://registry-1.docker.io'). Required when create\_proxy\_cache is true. | `string` | `"https://registry-1.docker.io"` | no |
| <a name="input_scans"></a> [scans](#input\_scans) | Map of vulnerability scans to trigger for images in the registry based on tag.<br>Key is an arbitrary identifier.<br>Attributes:<br>  - tag: (string, required) Tag of the image to scan (e.g. 'latest', 'v1.0.0').<br>  - repository\_id: (string, optional) UUID of the repository. If omitted or null, defaults to the created container registry ID. | <pre>map(object({<br>    tag           = string<br>    repository_id = optional(string, null)<br>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_credentials"></a> [credentials](#output\_credentials) | Registry access credentials (if fetch\_credentials is true). |
| <a name="output_id"></a> [id](#output\_id) | The ID of the container registry. |
| <a name="output_members"></a> [members](#output\_members) | Map of created registry members. |
| <a name="output_name"></a> [name](#output\_name) | The name of the container registry. |
| <a name="output_proxy_cache_id"></a> [proxy\_cache\_id](#output\_proxy\_cache\_id) | The proxy cache ID associated with the registry. |
| <a name="output_scans"></a> [scans](#output\_scans) | Map of triggered container registry vulnerability scans. |

## License

Apache 2.0 licensed. See [LICENSE](LICENSE) for details.