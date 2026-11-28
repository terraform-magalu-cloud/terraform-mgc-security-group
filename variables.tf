# variables.tf (Versão Aprimorada - MGC Provider 0.56.0)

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
  description = "Lista de objetos representando as regras de segurança. Campos egress, ipv e protocol possuem valores padrão. Portas são opcionais para permitir protocolos como ICMP ou ALL."

  type = list(object({
    description = optional(string)
    egress      = optional(bool, false)   # Default para Ingress
    ipv         = optional(number, 4)     # Default para IPv4
    port_min    = optional(number)        # Opcional para protocolos como ICMP ou ALL
    port_max    = optional(number)        # Opcional para protocolos como ICMP ou ALL
    protocol    = optional(string, "tcp") # Default para TCP
    cidr        = string
  }))
  default = []

  # 1. Validação de Versão de IP
  validation {
    condition = alltrue([
      for r in var.rules : contains([4, 6], r.ipv)
    ])
    error_message = "O atributo 'ipv' deve ser obrigatoriamente 4 ou 6."
  }

  # 2. Validação de Protocolo (Case Insensitive)
  validation {
    condition = alltrue([
      for r in var.rules : contains(["tcp", "udp", "icmp", "all"], lower(r.protocol))
    ])
    error_message = "O protocolo deve ser 'tcp', 'udp', 'icmp' ou 'all'."
  }

  # 3. Validação de Consistência de Portas e Obrigatoriedade para TCP/UDP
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
    error_message = "Para protocolos 'tcp' e 'udp', 'port_min' e 'port_max' são obrigatórios no intervalo 0-65535. Para 'icmp' ou 'all', as portas são opcionais."
  }

  # 4. Validação Básica de Formato CIDR
  validation {
    condition = alltrue([
      for r in var.rules : can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}/[0-9]{1,2}$|^([a-fA-F0-9:]+)/[0-9]{1,3}$", r.cidr))
    ])
    error_message = "O campo 'cidr' deve estar em um formato válido (ex: 0.0.0.0/0 ou 2001:db8::/32)."
  }
}

variable "interface_attachments" {
  description = "Lista opcional de IDs de interfaces de rede (VPC ou VM) para associar a este Security Group via mgc_network_security_groups_attach."
  type        = list(string)
  default     = []
}
