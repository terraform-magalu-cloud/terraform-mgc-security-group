# Example: Default basic security group with common web rules (HTTP and HTTPS)

provider "mgc" {
  api_key = var.api_key
  region  = "br-se1"
}

module "default_sg" {
  source      = "../../"
  name        = var.name
  description = "Security group for web traffic (HTTP/HTTPS)"

  rules = [
    {
      description = "Allow inbound HTTP access from anywhere"
      egress      = false
      ipv         = 4
      protocol    = "tcp"
      port_min    = 80
      port_max    = 80
      cidr        = "0.0.0.0/0"
    },
    {
      description = "Allow inbound HTTPS access from anywhere"
      egress      = false
      ipv         = 4
      protocol    = "tcp"
      port_min    = 443
      port_max    = 443
      cidr        = "0.0.0.0/0"
    }
  ]
}
