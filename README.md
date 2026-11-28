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

## Providers

| Name | Version |
|------|---------|
| <a name="provider_mgc"></a> [mgc](#provider\_mgc) | 0.56.0 |
| <a name="provider_terraform"></a> [terraform](#provider\_terraform) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [mgc_network_security_groups.this](https://registry.terraform.io/providers/MagaluCloud/mgc/latest/docs/resources/network_security_groups) | resource |
| [mgc_network_security_groups_attach.this](https://registry.terraform.io/providers/MagaluCloud/mgc/latest/docs/resources/network_security_groups_attach) | resource |
| [mgc_network_security_groups_rules.this](https://registry.terraform.io/providers/MagaluCloud/mgc/latest/docs/resources/network_security_groups_rules) | resource |
| [terraform_data.validate_rules](https://registry.terraform.io/providers/hashicorp/terraform/latest/docs/resources/data) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_name"></a> [name](#input\_name) | The name of the security group. Must be unique. | `string` | n/a | yes |
| <a name="input_create"></a> [create](#input\_create) | Controls if the security group and its rules should be created. | `bool` | `true` | no |
| <a name="input_description"></a> [description](#input\_description) | A brief description of the security group's purpose. | `string` | `"Managed by Terraform"` | no |
| <a name="input_disable_default_rules"></a> [disable\_default\_rules](#input\_disable\_default\_rules) | Disable default egress rules automatically created for new security groups (supported in mgc provider >= 0.56.0). | `bool` | `null` | no |
| <a name="input_interface_attachments"></a> [interface\_attachments](#input\_interface\_attachments) | Lista opcional de IDs de interfaces de rede (VPC ou VM) para associar a este Security Group via mgc\_network\_security\_groups\_attach. | `list(string)` | `[]` | no |
| <a name="input_rules"></a> [rules](#input\_rules) | Lista de objetos representando as regras de segurança. Campos egress, ipv e protocol possuem valores padrão. Portas são opcionais para permitir protocolos como ICMP ou ALL. | <pre>list(object({<br>    description = optional(string)<br>    egress      = optional(bool, false)   # Default para Ingress<br>    ipv         = optional(number, 4)     # Default para IPv4<br>    port_min    = optional(number)        # Opcional para protocolos como ICMP ou ALL<br>    port_max    = optional(number)        # Opcional para protocolos como ICMP ou ALL<br>    protocol    = optional(string, "tcp") # Default para TCP<br>    cidr        = string<br>  }))</pre> | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_attachments"></a> [attachments](#output\_attachments) | The map of interface attachments associated with the security group. |
| <a name="output_disable_default_rules"></a> [disable\_default\_rules](#output\_disable\_default\_rules) | Whether default rules were disabled for the security group. |
| <a name="output_id"></a> [id](#output\_id) | The unique identifier of the security group. |
| <a name="output_name"></a> [name](#output\_name) | The name of the security group. |
| <a name="output_rules"></a> [rules](#output\_rules) | The list of rule resources associated with the security group. |
| <a name="output_rules_by_key"></a> [rules\_by\_key](#output\_rules\_by\_key) | The map of rule resources keyed by their unique identifier. |

## License

Apache 2.0 licensed. See [LICENSE](LICENSE) for details.
