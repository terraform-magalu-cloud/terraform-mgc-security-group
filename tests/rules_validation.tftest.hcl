# tests/rules_validation.tftest.hcl

mock_provider "mgc" {}

variables {
  name = "sg-validations"
}

# 1. Falha esperada: Nome com menos de 5 caracteres
run "expect_error_short_name" {
  command = plan

  variables {
    name = "sg1"
  }

  expect_failures = [
    var.name
  ]
}

# 2. Falha esperada: Versão IP inválida (diferente de 4 e 6)
run "expect_error_invalid_ipv" {
  command = plan

  variables {
    name = "sg-test-ipv"
    rules = [
      {
        description = "Invalid IP version"
        egress      = false
        ipv         = 5
        port_min    = 80
        port_max    = 80
        protocol    = "tcp"
        cidr        = "0.0.0.0/0"
      }
    ]
  }

  expect_failures = [
    var.rules
  ]
}

# 3. Falha esperada: Protocolo não permitido
run "expect_error_invalid_protocol" {
  command = plan

  variables {
    name = "sg-test-proto"
    rules = [
      {
        description = "Invalid protocol"
        egress      = false
        ipv         = 4
        port_min    = 80
        port_max    = 80
        protocol    = "ftp"
        cidr        = "0.0.0.0/0"
      }
    ]
  }

  expect_failures = [
    var.rules
  ]
}

# 4. Falha esperada: Intervalo de portas inconsistente (porta mínima maior que máxima)
run "expect_error_invalid_port_range" {
  command = plan

  variables {
    name = "sg-test-ports"
    rules = [
      {
        description = "Inverted ports"
        egress      = false
        ipv         = 4
        port_min    = 443
        port_max    = 80
        protocol    = "tcp"
        cidr        = "0.0.0.0/0"
      }
    ]
  }

  expect_failures = [
    var.rules
  ]
}

# 5. Falha esperada: CIDR com formato inválido
run "expect_error_invalid_cidr" {
  command = plan

  variables {
    name = "sg-test-cidr"
    rules = [
      {
        description = "Invalid CIDR"
        egress      = false
        ipv         = 4
        port_min    = 80
        port_max    = 80
        protocol    = "tcp"
        cidr        = "invalid-ip-format"
      }
    ]
  }

  expect_failures = [
    var.rules
  ]
}


# 6. Falha esperada: Portas nulas para protocolo TCP
run "expect_error_missing_ports_tcp" {
  command = plan

  variables {
    name = "sg-test-missing-ports"
    rules = [
      {
        description = "TCP without ports"
        egress      = false
        ipv         = 4
        protocol    = "tcp"
        cidr        = "0.0.0.0/0"
      }
    ]
  }

  expect_failures = [
    var.rules
  ]
}
