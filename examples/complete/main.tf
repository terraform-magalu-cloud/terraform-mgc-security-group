# Example: Complete Security Group showcasing all available features in provider >= 0.56.0:
# - disable_default_rules = true
# - interface_attachments support
# - Multiple protocols: TCP, UDP, ICMP (port-free), and ALL
# - Ingress and Egress rules
# - Port ranges (port_min to port_max)

provider "mgc" {
  api_key = var.api_key
  region  = "br-se1"
}

module "complete_sg" {
  source                = "../../"
  name                  = var.name
  description           = "Complete security group demo with TCP, UDP, ICMP and interface attach"
  disable_default_rules = true

  # Optional interface attachments (e.g. attaching to VPC or VM network interfaces)
  interface_attachments = [
    # "00000000-0000-0000-0000-000000000001" # Replace with real interface_id in production
  ]

  rules = [
    # 1. Ingress TCP Web Traffic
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
    },
    # 2. Ingress UDP Traffic (DNS)
    {
      description = "Allow inbound UDP DNS queries from internal network"
      egress      = false
      ipv         = 4
      protocol    = "udp"
      port_min    = 53
      port_max    = 53
      cidr        = "10.0.0.0/16"
    },
    # 3. Ingress ICMP (Ping) - Ports are optional for ICMP
    {
      description = "Allow inbound ping (ICMP) from corporate network"
      egress      = false
      ipv         = 4
      protocol    = "icmp"
      cidr        = "192.168.1.0/24"
    },
    # 4. Ingress High Port Range
    {
      description = "Allow application ephemeral ports from internal VPC"
      egress      = false
      ipv         = 4
      protocol    = "tcp"
      port_min    = 8000
      port_max    = 8080
      cidr        = "10.0.0.0/8"
    },
    # 5. Custom Egress Rule
    {
      description = "Allow outbound HTTPS for software updates"
      egress      = true
      ipv         = 4
      protocol    = "tcp"
      port_min    = 443
      port_max    = 443
      cidr        = "0.0.0.0/0"
    }
  ]
}
