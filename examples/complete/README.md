# Complete Example

This example demonstrates how to configure all supported features of the **terraform-mgc-security-group** module with Magalu Cloud Provider version `>= 0.56.0`:

- `disable_default_rules = true`: removes the default egress rules created by the cloud.
- `interface_attachments`: associates the security group with network interfaces (VPC or VM).
- Protocol flexibility: supports `tcp`, `udp`, `icmp` (without requiring port ranges), and `all`.
- Range of ports: `port_min` and `port_max`.
- Ingress and egress direction management.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.11.1 |
| <a name="requirement_mgc"></a> [mgc](#requirement\_mgc) | >= 0.56.0 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_complete_sg"></a> [complete\_sg](#module\_complete\_sg) | ../../ | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_api_key"></a> [api\_key](#input\_api\_key) | The API Key for authentication with the Magalu Cloud API. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | The name prefix for the security group resources. | `string` | `"sg-complete-example"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_attachments"></a> [attachments](#output\_attachments) | The interface attachments associated with the security group. |
| <a name="output_disable_default_rules"></a> [disable\_default\_rules](#output\_disable\_default\_rules) | Whether default rules were disabled for the security group. |
| <a name="output_id"></a> [id](#output\_id) | The ID of the created security group. |
| <a name="output_name"></a> [name](#output\_name) | The name of the created security group. |
| <a name="output_rules"></a> [rules](#output\_rules) | The list of rules associated with the security group. |
| <a name="output_rules_by_key"></a> [rules\_by\_key](#output\_rules\_by\_key) | The map of rules associated with the security group. |
<!-- END_TF_DOCS -->
