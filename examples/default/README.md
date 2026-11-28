# Default Example

This example demonstrates how to provision a basic **Network Security Group** on Magalu Cloud with standard HTTP and HTTPS ingress rules.

## Usage

```hcl
module "default_sg" {
  source      = "terraform-magalu-cloud/security-group/mgc"
  version     = "~> 2.1"
  name        = "my-web-sg"
  description = "Web servers security group"

  rules = [
    {
      description = "Allow inbound HTTP"
      egress      = false
      ipv         = 4
      protocol    = "tcp"
      port_min    = 80
      port_max    = 80
      cidr        = "0.0.0.0/0"
    },
    {
      description = "Allow inbound HTTPS"
      egress      = false
      ipv         = 4
      protocol    = "tcp"
      port_min    = 443
      port_max    = 443
      cidr        = "0.0.0.0/0"
    }
  ]
}
```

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
| <a name="module_default_sg"></a> [default\_sg](#module\_default\_sg) | ../../ | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_api_key"></a> [api\_key](#input\_api\_key) | The API Key for authentication with the Magalu Cloud API. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | The name prefix for the security group resources. | `string` | `"sg-default-example"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_id"></a> [id](#output\_id) | The ID of the created security group. |
| <a name="output_name"></a> [name](#output\_name) | The name of the created security group. |
| <a name="output_rules"></a> [rules](#output\_rules) | The list of rules associated with the security group. |
<!-- END_TF_DOCS -->
