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
| <a name="input_region"></a> [region](#input\_region) | Magalu Cloud region | `string` | `"br-se1"` | no |
| <a name="input_registry_name"></a> [registry\_name](#input\_registry\_name) | Name of the container registry | `string` | `"my-default-registry"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_registry_id"></a> [registry\_id](#output\_registry\_id) | ID of the created container registry |
| <a name="output_registry_name"></a> [registry\_name](#output\_registry\_name) | Name of the created container registry |
<!-- END_TF_DOCS -->