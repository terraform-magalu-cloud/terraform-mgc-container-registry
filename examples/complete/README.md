<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5.0 |
| <a name="requirement_mgc"></a> [mgc](#requirement\_mgc) | >= 0.56.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.5.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_random"></a> [random](#provider\_random) | 3.9.1 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_container_registry"></a> [container\_registry](#module\_container\_registry) | ../../ | n/a |

## Resources

| Name | Type |
|------|------|
| [random_string.suffix](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/string) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_api_key"></a> [api\_key](#input\_api\_key) | Magalu Cloud API Key. If not set, the provider reads from MGC\_API\_KEY environment variable. | `string` | `null` | no |
| <a name="input_member_user_id"></a> [member\_user\_id](#input\_member\_user\_id) | Optional additional Magalu Cloud user UUID to associate as a member. The creator user is automatically a member upon creation. Default is null. | `string` | `null` | no |
| <a name="input_region"></a> [region](#input\_region) | Magalu Cloud region | `string` | `"br-se1"` | no |
| <a name="input_registry_name"></a> [registry\_name](#input\_registry\_name) | Name of the container registry | `string` | `"my-complete-registry"` | no |
| <a name="input_scan_repository_id"></a> [scan\_repository\_id](#input\_scan\_repository\_id) | Optional repository UUID to scan. Must be a repository that exists inside this registry. Default is null. | `string` | `null` | no |
| <a name="input_scan_tag"></a> [scan\_tag](#input\_scan\_tag) | Optional tag or digest of the image to scan. Default is null. | `string` | `"latest"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_credentials"></a> [credentials](#output\_credentials) | Container registry credentials |
| <a name="output_members"></a> [members](#output\_members) | Configured members for the registry |
| <a name="output_proxy_cache_id"></a> [proxy\_cache\_id](#output\_proxy\_cache\_id) | ID of the created proxy cache |
| <a name="output_registry_id"></a> [registry\_id](#output\_registry\_id) | ID of the created container registry |
| <a name="output_registry_name"></a> [registry\_name](#output\_registry\_name) | Name of the created container registry |
| <a name="output_scans"></a> [scans](#output\_scans) | Vulnerability scans triggered for the registry images |
<!-- END_TF_DOCS -->