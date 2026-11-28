# variables.tf (MGC Provider >= 0.56.0)

variable "create" {
  description = "Controls if the security group and its rules should be created."
  type        = bool
  default     = true
}

variable "name" {
  description = "The name of the security group. Must be unique."
  type        = string
  validation {
    condition     = length(var.name) >= 5
    error_message = "The security group name must be at least 5 characters long."
  }
}

variable "description" {
  description = "A brief description of the security group's purpose."
  type        = string
  default     = "Managed by Terraform"
}

variable "disable_default_rules" {
  description = "Disable default egress rules automatically created for new security groups (supported in mgc provider >= 0.56.0)."
  type        = bool
  default     = null
}

variable "rules" {
  description = "List of objects representing security group rules. Egress, ipv and protocol fields have default values. Ports are optional to support protocols such as ICMP or ALL."

  type = list(object({
    description = optional(string)
    egress      = optional(bool, false)   # Default: Ingress
    ipv         = optional(number, 4)     # Default: IPv4
    port_min    = optional(number)        # Optional for protocols like ICMP or ALL
    port_max    = optional(number)        # Optional for protocols like ICMP or ALL
    protocol    = optional(string, "tcp") # Default: TCP
    cidr        = string
  }))
  default = []

  # 1. IP Version Validation
  validation {
    condition = alltrue([
      for r in var.rules : contains([4, 6], r.ipv)
    ])
    error_message = "The 'ipv' attribute must be either 4 or 6."
  }

  # 2. Protocol Validation (Case Insensitive)
  validation {
    condition = alltrue([
      for r in var.rules : contains(["tcp", "udp", "icmp", "all"], lower(r.protocol))
    ])
    error_message = "Protocol must be 'tcp', 'udp', 'icmp', or 'all'."
  }

  # 3. Port Consistency Validation and Requirement for TCP/UDP
  validation {
    condition = alltrue([
      for r in var.rules : (
        contains(["tcp", "udp"], lower(r.protocol)) ? (
          (r.port_min != null && r.port_max != null) ? (
            r.port_min <= r.port_max && r.port_min >= 0 && r.port_max <= 65535
          ) : false
          ) : (
          (r.port_min == null && r.port_max == null) ? true : (
            (r.port_min != null && r.port_max != null) ? (
              r.port_min <= r.port_max && r.port_min >= 0 && r.port_max <= 65535
            ) : false
          )
        )
      )
    ])
    error_message = "For 'tcp' and 'udp' protocols, 'port_min' and 'port_max' are required and must be within 0-65535. For 'icmp' or 'all', ports are optional."
  }

  # 4. CIDR Format Validation
  validation {
    condition = alltrue([
      for r in var.rules : can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]{1,2}$|^([a-fA-F0-9:]+)/[0-9]{1,3}$", r.cidr))
    ])
    error_message = "The 'cidr' field must be in a valid CIDR format (e.g., 0.0.0.0/0 or 2001:db8::/32)."
  }
}

variable "interface_attachments" {
  description = "Optional list of network interface IDs (VPC or VM) to associate with this Security Group via mgc_network_security_groups_attach."
  type        = list(string)
  default     = []
}
