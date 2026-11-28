<img title="Magalu Cloud" alt="Logo da Magalu Cloud" src="https://raw.githubusercontent.com/terraform-magalu-cloud/.github/61d26ff88c3d74c97d46c0957afd36894b8bbed1/profile/img/magalu.png" width="100" height="100">  <img title="Terraform" alt="Logo do Terraform" src="https://raw.githubusercontent.com/terraform-magalu-cloud/.github/61d26ff88c3d74c97d46c0957afd36894b8bbed1/profile/img/terraform.png" width="100" height="100">

[![License](https://img.shields.io/github/license/terraform-magalu-cloud/terraform-mgc-security-group?style=flat-square)](LICENSE)
[![Release](https://img.shields.io/github/v/release/terraform-magalu-cloud/terraform-mgc-security-group?style=flat-square)](https://github.com/terraform-magalu-cloud/terraform-mgc-security-group/releases)
[![Terraform Version](https://img.shields.io/badge/Terraform-%3E%3D%201.11.1-623CE4.svg?logo=terraform&style=flat-square)](https://www.terraform.io/)
[![MGC Version](https://img.shields.io/badge/MGC%20Provider-%3E%3D%200.56.0-0086FF.svg?style=flat-square)](https://registry.terraform.io/providers/MagaluCloud/mgc/latest)

## Summary
Terraform module to provision and manage **Network Security Groups** and rules on **Magalu Cloud (MGC)**, supporting automated ingress/egress rules, CIDR validation, default rules disabling, and interface attachments.

This module is maintained by the community. If you want to contribute, check our repository:
[terraform-magalu-cloud/how-can-help](https://github.com/terraform-magalu-cloud/how-can-help)

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.11.1 |
| <a name="requirement_mgc"></a> [mgc](#requirement\_mgc) | >= 0.56.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | ~> 3.7.2 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_mgc"></a> [mgc](#provider\_mgc) | 0.56.0 |
| <a name="provider_random"></a> [random](#provider\_random) | 3.7.2 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_example"></a> [example](#module\_example) | ../ | n/a |

## Resources

| Name | Type |
|------|------|
| [mgc_network_security_groups_rules.ssh_exposed](https://registry.terraform.io/providers/MagaluCloud/mgc/latest/docs/resources/network_security_groups_rules) | resource |
| [random_string.sufix](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/string) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_api_key"></a> [api\_key](#input\_api\_key) | The API Key for authentication with the Magalu Cloud API. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | The name prefix for the security group resources. | `string` | `"example"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_attachments"></a> [attachments](#output\_attachments) | The interface attachments associated with the created security group. |
| <a name="output_disable_default_rules"></a> [disable\_default\_rules](#output\_disable\_default\_rules) | Whether default rules are disabled for the security group. |
| <a name="output_id"></a> [id](#output\_id) | The ID of the created security group. |
| <a name="output_name"></a> [name](#output\_name) | The name of the created security group. |
| <a name="output_rules"></a> [rules](#output\_rules) | The rules associated with the created security group. |
| <a name="output_rules_by_key"></a> [rules\_by\_key](#output\_rules\_by\_key) | The map of rules associated with the created security group. |

## License

Apache 2.0 licensed. See [LICENSE](LICENSE) for details.
