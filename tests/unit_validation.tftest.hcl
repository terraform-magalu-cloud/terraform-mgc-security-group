# tests/unit_validation.tftest.hcl

mock_provider "mgc" {}

variables {
  name        = "sg-test-unit"
  description = "Test security group unit validation"
}

# 1. Testa a criação básica com valores padrão
run "verify_default_creation" {
  command = plan

  variables {
    name = "sg-web-test"
    rules = [
      {
        description = "Allow HTTP"
        egress      = false
        ipv         = 4
        port_min    = 80
        port_max    = 80
        protocol    = "tcp"
        cidr        = "0.0.0.0/0"
      }
    ]
  }

  assert {
    condition     = mgc_network_security_groups.this[0].name == "sg-web-test"
    error_message = "O nome do security group planejado diverge do informado."
  }

  assert {
    condition     = length(keys(mgc_network_security_groups_rules.this)) == 1
    error_message = "Deveria ter sido planejada exatamente 1 regra de segurança."
  }
}

# 2. Testa o comportamento quando create = false
run "verify_create_false" {
  command = plan

  variables {
    create = false
    name   = "sg-disabled-test"
    rules = [
      {
        description = "Allow SSH"
        egress      = false
        ipv         = 4
        port_min    = 22
        port_max    = 22
        protocol    = "tcp"
        cidr        = "10.0.0.0/8"
      }
    ]
  }

  assert {
    condition     = length(mgc_network_security_groups.this) == 0
    error_message = "O recurso mgc_network_security_groups não deve ser planejado quando create = false."
  }

  assert {
    condition     = length(keys(mgc_network_security_groups_rules.this)) == 0
    error_message = "Nenhuma regra deve ser planejada quando create = false."
  }
}

# 3. Testa suporte aos novos recursos do provider (disable_default_rules e interface_attachments)
run "verify_provider_056_features" {
  command = plan

  variables {
    name                  = "sg-v056-features"
    disable_default_rules = true
    interface_attachments = ["nic-12345", "nic-67890"]
    rules = [
      {
        description = "Allow all ICMP"
        egress      = false
        ipv         = 4
        protocol    = "icmp"
        cidr        = "192.168.0.0/16"
      }
    ]
  }

  assert {
    condition     = mgc_network_security_groups.this[0].disable_default_rules == true
    error_message = "O atributo disable_default_rules deveria ser true."
  }

  assert {
    condition     = length(keys(mgc_network_security_groups_attach.this)) == 2
    error_message = "Deveriam existir 2 attachments planejados para as interfaces."
  }
}
